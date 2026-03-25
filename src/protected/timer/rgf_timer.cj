/**
 * Copyright 2025 RaoZiJun
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *    http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 *
 * Runtime Library Exception to the Apache 2.0 License:
 *
 * As an exception, if you use this Software to compile your source code and
 * portions of this Software are embedded into the binary product as a result,
 * you may redistribute such product without providing attribution as would
 * otherwise be required by Sections 4(a), 4(b) and 4(d) of the License.
 */
protected package rgf.protected.timer
import std.sync.*
import std.time.MonoTime

/**
 * 此处定义了 RTimer ， RTimer 基于 std.sync.timer 改进而来
 * RTimer相较于 std.sync.timer 而言，更适用于 UI 动画相关的开发
*/

const TIMER_BLOCK_BUFFER_SIZE = 1 << 7 // TimerBlock中缓冲区的初始大小
const TIMER_LIST_DEFAULT_CAPACITY = 16 // TimerList的初始容量

/**
 * RTimer 用于在指定时间点或经过指定时间间隔后，执行一次或多次指定的任务。
 * 1. 每个 RTimer 会创建一个新线程来执行与其关联的任务。
 * 2. 一个 RTimer 在初始化时只能绑定一个任务，且初始化后无法重置。
 * 3. 当与 RTimer 关联的任务完成或被取消时，RTimer 结束其生命周期，随后可被 GC 回收。
 *    反之，在关联任务未完成或未被主动取消之前，RTimer 在任何情况下都不会被 GC 回收，
 *    以此确保关联任务一定会被执行。
 * 4. 如果系统繁忙，任务的触发时间可能会受到影响。
 *    RTimer 不保证任务触发的准时性。
 *    RTimer 仅保证当任务的触发时间小于或等于当前时间时，任务会被执行；
 *    后续的任务将被顺延。
 * 5. RTimer 不会主动捕获其关联任务抛出的异常。
 *    只要任务出现未被捕获的异常，RTimer 将失效。
 */
/**
*  @brief RGF定时器
*/
public class RTimer <: Hashable  & Equatable<RTimer>{
    private static let INSTANCE_ID = AtomicInt64(1)
    private let id = INSTANCE_ID.fetchAdd(1)

    private let scheduler: TimerScheduler
    let task: () -> ?Duration
    var endTime: MonoTime
    var isEnabled = true
    var complete: ?()->Unit = None

    init(delay: Duration, task: () -> ?Duration,complete:?()->Unit) {
        let realDelay = if (delay > Duration.Zero) {
            delay
        } else {
            Duration.Zero
        }

        this.scheduler = TimerScheduler.getScheduler(id)
        this.task = task
        this.complete = complete
        try {
            this.endTime = MonoTime.now() + realDelay
        } catch (e: ArithmeticException) {
            this.endTime = MonoTime.now() + realDelay / 2
        }

        this.scheduler.add(this)
    }

    /**
    * @brief 创建一个延迟定时器
    * @explain
    * 创建一个定时器，与其关联的任务被调度执行的次数取决于其返回值。
    * 如果 \@p delay 持续时间小于 `Duration.Zero`，则关联任务将被立即调度执行。
    * 如果 \@p task 返回 `Option.None`，定时器将停止调度任务运行；
    * 如果返回 `Option.Some(v)` 且 `v > Duration.Zero`，则下一次运行前的最小间隔将被设置为 v；
    * 否则，关联任务将被立即调度执行。
    *
    * @param delay 从当前时间到首次调度关联任务运行的时间间隔。
    * @param task 由定时器调度执行的关联任务。
    *
    * @return 一个 RTimer 实例。
    */
    public static func after(delay: Duration, task: () -> Option<Duration>): RTimer {
        RTimer(delay, task , Option<()->Unit>.None)
    }

    /**
    * @brief 创建一个单次调用定时器
    * @explain
    * 创建一个一次性定时器，与其关联的任务只会被调度执行一次。
    * 如果 \@p delay 持续时间小于 `Duration.Zero`，则关联任务将被立即调度执行。
    *
    * @param delay 从当前时间到首次调度关联任务运行的时间间隔。
    * @param task 由定时器调度执行的关联任务。
    */
    public static func once(delay: Duration, task: () -> Unit): RTimer {
        RTimer(delay,{=>
            task()
            None
        },Option<()->Unit>.None) 
    }

    /**
    * @brief 创建一个不断重复的定时器
    * @explain
    * 创建一个周期性的定时器，与其关联的任务将被调度以重复执行。
    * 如果 \@p delay 持续时间小于 `Duration.Zero`，则关联任务将被立即调度执行。
    *
    * @param delay 从当前时间到首次调度关联任务运行的时间间隔。
    * @param interval 相邻两次执行关联任务之间的最小时间间隔。
    * @param task 由定时器调度执行的关联任务。
    * @param style 追赶模式，默认是 Burst。
    * @param complete 定时器结束前的回调。
    *
    * @throws IllegalArgumentException 如果 \@p interval 小于或等于 `Duration.Zero` 时抛出。
    * @note 对于UI动画而言，建议使用 CatchupStyle.Burst 模式
    */
    public static func repeat(delay: Duration, interval: Duration, task: () -> Unit, style!: CatchupStyle = Burst,
        complete!:?()->Unit = None): RTimer {
        if (interval <= Duration.Zero) {
            throw IllegalArgumentException("Interval cannot be less than or equal to Duration.Zero.")
        }

        let nextTick = match (style) {
            case Delay => delayStyleTick(interval)
            case Burst => burstStyleTick(delay, interval)
            case Skip => skipStyleTick(delay, interval)
        }

        RTimer(delay,{=>
            task()
            nextTick()
        },complete) 
    }

    /**
    * @brief 创建一个重复一定时间的定时器
    * @explain
    * 创建一个周期性的定时器，与其关联的任务将被调度以重复执行。
    * 如果 \@p delay 时间点早于当前时间，则关联任务将被立即调度执行。
    *
    * @param period 自 \@p delay 起，关联任务可以被调度的最大持续时间。
    * @param delay 从当前时间到首次调度关联任务运行的时间间隔。
    * @param interval 相邻两次执行关联任务之间的最小时间间隔。
    * @param task 由定时器调度执行的关联任务。
    * @param style 追赶模式，默认是 Burst。
    * @param complete 定时器结束前的回调。
    *
    * @throws IllegalArgumentException 当 \@p period 小于或等于 `Duration.Zero`，
    *                                  或者 \@p interval 小于或等于 `Duration.Zero` 时抛出。
    * @note 对于UI动画而言，建议使用 CatchupStyle.Burst 模式
    */
    public static func repeatDuring(period: Duration, delay: Duration, interval: Duration, task: () -> Unit,
        style!: CatchupStyle = Burst,
        complete!:?()->Unit = None): RTimer {
        if (period <= Duration.Zero) {
            throw IllegalArgumentException("Period cannot be less than or equal to Duration.Zero.")
        }
        if (interval <= Duration.Zero) {
            throw IllegalArgumentException("Interval cannot be less than or equal to Duration.Zero.")
        }

        let innerTick = match (style) {
            case Delay => delayStyleTick(interval)
            case Burst => burstStyleTick(delay, interval)
            case Skip => skipStyleTick(delay, interval)
        }
        let nextTick = tickDuring(delay, period, innerTick)

        RTimer(delay,{=>
            task()
            nextTick()
        },complete) 
    }

    /**
    * @brief 创建一个重复一定次数的定时器
    * @explain
    * 创建一个周期性的定时器，与其关联的任务将被调度以重复执行。
    * 如果 \@p delay 时间小于 `Duration.Zero`，则关联任务将被立即调度执行。
    *
    * @param count 与定时器关联的任务计划运行的次数。
    * @param delay 从当前时间到首次调度关联任务运行的时间间隔。
    * @param interval 相邻两次执行关联任务之间的最小时间间隔。
    * @param task 由定时器调度执行的关联任务。
    * @param style 追赶模式，默认是 Burst。
    * @param complete 定时器结束前的回调。
    *
    * @throws IllegalArgumentException 当 \@p count 小于或等于 0，
    *                                  或者 \@p interval 小于或等于 `Duration.Zero` 时抛出。
    * @note 对于UI动画而言，建议使用 CatchupStyle.Burst 模式
    */
    public static func repeatTimes(count: Int64, delay: Duration, interval: Duration, task: () -> Unit,
        style!: CatchupStyle = Burst,
        complete!:?()->Unit = None): RTimer {
        if (count <= 0) {
            throw IllegalArgumentException("Count cannot be less than or equal to 0.")
        }
        if (interval <= Duration.Zero) {
            throw IllegalArgumentException("Interval cannot be less than or equal to Duration.Zero.")
        }

        let innerTick = match (style) {
            case Delay => delayStyleTick(interval)
            case Burst => burstStyleTick(delay, interval)
            case Skip => skipStyleTick(delay, interval)
        }
        let nextTick = tickTimes(count, innerTick)

        RTimer(delay,{=>
            task()
            nextTick()
        },complete) 
    }

    /**
    * @brief 及时取消当前定时器
    * @explain
    * 取消 RTimer，与其关联的任务将不再被调度执行。
    * 如果在调用 `cancel` 时关联的任务正在运行，则取消操作不会中断当前正在运行的任务。
    * 该方法不会阻塞当前线程。
    * 多次调用 `cancel` 等同于只调用一次。
    */
    public func cancel(): Unit {
        // Thread security does not need to be considered.
        // Because the impact of repeatedly setting disable and increasing the number of cancels by 1 is controllable.
        if (isEnabled) {
            isEnabled = false
            scheduler.addCancelCount()
        }
    }

    /**
     * @brief 检查两个RTimer实例是否实际上是同一个。
     */
    public operator func ==(rhs: RTimer): Bool {
        refEq(this, rhs)
    }
    /**
     * @brief 检查两个RTimer实例是否实际上不同。
     */
    public operator func !=(rhs: RTimer): Bool {
        !refEq(this, rhs)
    }
    /**
     * @brief 获取定时器 hash 码
     */
    public func hashCode(): Int64 {
        return id
    }

    func nextRound(duration: Duration): Unit {
        endTime = MonoTime.now() + duration
        scheduler.add(this)
    }
}

/**
 * CatchupStyle Delay, ticks at fix interval after previous task completed.
 *
 * Looks like:
 *      Time: |    1    |    2    |    3    |    4    |    5    |    6    |    7    |    8    |
 * Tick Time: |  delay  | task ---| very very long task ---| task ---| task ---| task ---| task ---|
 */
func delayStyleTick(interval: Duration): () -> ?Duration {
    return {=> interval}
}

/**
 * CatchupStyle Burst, ticks at fix interval, will tick as fast as possible until caught up.
 *
 * Looks like:
 *      Time: |    1    |    2    |    3    |    4    |    5    |    6    |    7    |    8    |
 * Tick Time: |  delay  | task ---| very very long task | task | task | task | task | task ---|
 */
func burstStyleTick(delay: Duration, interval: Duration): () -> ?Duration {
    // the `lastTime' should be at `delay`
    let lastTime: Box<MonoTime>
    try {
        lastTime = Box<MonoTime>(MonoTime.now() + delay)
    } catch (e: ArithmeticException) {
        // delay is too large, timer will never tick
        return {=> None}
    }

    return {
        =>
        let now = MonoTime.now()

        // calculate the next tick time
        let nextTime = lastTime.value + interval

        // `nextTime - now` is the next interval
        if (nextTime >= now) {
            lastTime.value = nextTime
            return nextTime - now
        }

        // catchup step by step
        lastTime.value = nextTime
        // tick immediately
        return Duration.Zero
    }
}

/**
 * CatchupStyle Skip, ticks at fix interval, will skip the ticks until caught up.
 *
 * Looks like:
 *      Time: |    1    |    2    |    3    |    4    |    5    |    6    |    7    |    8    |
 * Tick Time: |  delay  | task ---| very very long task | task -| task ---| task ---| task ---|
 */
func skipStyleTick(delay: Duration, interval: Duration): () -> ?Duration {
    // the `lastTime' should be at `delay`
    let lastTime: Box<MonoTime>
    try {
        lastTime = Box<MonoTime>(MonoTime.now() + delay)
    } catch (e: ArithmeticException) {
        // delay is too large, timer will never tick
        return {=> None}
    }

    return {
        =>
        let now = MonoTime.now()

        // calculate the next tick time
        var nextTime = lastTime.value + interval

        // `nextTime - now` is the next interval
        if (nextTime >= now) {
            lastTime.value = nextTime
            return nextTime - now
        }

        // skip missed ticks
        while (nextTime < now) {
            nextTime += interval
        }
        lastTime.value = nextTime - interval

        // tick immediately
        return Duration.Zero
    }
}

func tickDuring(delay: Duration, period: Duration, nextTick: () -> ?Duration): () -> ?Duration {
    let firstTickTime: MonoTime
    try {
        firstTickTime = MonoTime.now() + delay
    } catch (e: ArithmeticException) {
        // delay is too large, timer will never tick
        return {=> None}
    }
    let finalTime: MonoTime
    try {
        finalTime = firstTickTime + period
    } catch (e: ArithmeticException) {
        // tick until cancel
        return {=> nextTick()}
    }

    return {
        =>
        let now = MonoTime.now()
        // last tick time <= finalTime
        if (now > finalTime) {
            return None
        }

        if (let Some(interval) <- nextTick()) {
            if (now + interval > finalTime) {
                return None
            }
            return interval
        }
        return None
    }
}

func tickTimes(count: Int64, nextTick: () -> ?Duration): () -> ?Duration {
    let cnt = Box<Int64>(1)
    return {
        =>
        if (cnt.value >= count) {
            return None
        }
        cnt.value++
        nextTick()
    }
}

class TimerScheduler {
    private static const SCHEDULER_COUNT = 64
    private static let schedulers: Array<TimerScheduler>
    static init() {
        schedulers = Array<TimerScheduler>(SCHEDULER_COUNT) {_ => TimerScheduler()}
    }
    static func getScheduler(id: Int64) {
        schedulers[id % SCHEDULER_COUNT]
    }

    private let queue = TimerQueue()
    private var heap = TimerHeap()
    // 通知机制 - 新{
    @When[cjc_version >= "1.0.0"]
    private let mtx = Mutex()
    @When[cjc_version >= "1.0.0"]
    private let condition:Condition = synchronized(mtx) { mtx.condition() }
    @When[cjc_version >= "1.0.0"]
    private func mtxNotify(){ condition.notify() }
    @When[cjc_version >= "1.0.0"]
    private func mtxWait(timeout!: Duration = Duration.Max){ condition.wait(timeout:timeout) }
    // }
    // 通知机制 - 旧{
    @When[cjc_version < "1.0.0"]
    private let mtx = Monitor()
    @When[cjc_version < "1.0.0"]
    private func mtxNotify(){ mtx.notify() }
    @When[cjc_version < "1.0.0"]
    private func mtxWait(timeout!: Duration = Duration.Max){ mtx.wait(timeout:timeout) }
    // }

    private let isRunning = AtomicBool(false)
    private let cancelCount = AtomicInt64(0)

    func add(timer: RTimer) {
        if (!timer.isEnabled) {
            timer.complete?()
            return
        }
        if (MonoTime.now() > timer.endTime) {
            execute(timer)
            return
        }
        synchronized(mtx) {
            queue.add(timer)
            mtxNotify()
        }
        start()
    }

    private func start() {
        if (!isRunning.compareAndSwap(false, true)) {
            return
        }
        spawn {
            while (true) {
                consume()
                schedule()
                let count = cancelCount.load()
                // Refer to the general implementation in the industry for determining whether to clear the cancelled Timers.
                if (count > heap.size / 4 && count > 10) {
                    clearCancelledTimers()
                }
            }
        }
    }

    private func consume() {
        while (let Some(t) <- queue.remove()) {
            heap.add(t)
        }
    }

    private func schedule(): Unit {
        if (heap.isEmpty) {
            synchronized(mtx) {
                if (queue.isEmpty()) {
                    mtxWait()
                }
            }
            return
        }
        let timer = heap.top()
        if (!timer.isEnabled) {
            timer.complete?()
            heap.poll()
            cancelCount.fetchSub(1)
            return
        }

        let time = MonoTime.now()
        if (time >= timer.endTime) {
            execute(timer)
            heap.poll()
            return
        }
        synchronized(mtx) {
            mtxWait(timeout: timer.endTime - time)
        }
    }

    private func execute(timer: RTimer) {
        spawn {
            let duration = try {
                timer.task()
            } catch(e:Exception) {
                // 遇到异常就打印异常内容
                // e.printStackTrace()
                // 并且结束本 Timer
                Option<Duration>.None
            }
            if (let Some(d) <- duration) {
                timer.nextRound(d)
            }else{
                timer.isEnabled = false
                timer.complete?()
            }
        }
    }

    func addCancelCount() {
        cancelCount.fetchAdd(1)
    }

    private func clearCancelledTimers() {
        cancelCount.store(0)
        let source = heap
        heap = TimerHeap()
        while (!source.isEmpty) {
            let timer = source.poll()
            if (timer.isEnabled) {
                heap.add(timer)
            }
        }
    }
}

class TimerHeap {
    private static const NODE_SIZE = 4

    private let data = TimerList()
    prop size: Int64 {
        get() {
            return data.size
        }
    }
    prop isEmpty: Bool {
        get() {
            return data.isEmpty()
        }
    }

    func add(e: RTimer) {
        data.add(e)
        siftUp()
    }

    // This func do not have empty check, do not call this func when heap is empty
    func top(): RTimer {
        data[0]
    }

    // This func do not have empty check, do not call this func when heap is empty
    func poll(): RTimer {
        let top = data[0]
        data[0] = data[data.size - 1]
        data.remove(at: data.size - 1)
        siftDown()
        return top
    }

    private func siftUp() {
        var i = size - 1
        while (i > 0) {
            var parent = (i - 1) / NODE_SIZE
            if (!(data[i].endTime < data[parent].endTime)) {
                break
            }
            (data[parent], data[i]) = (data[i], data[parent])
            i = parent
        }
    }

    private func siftDown() {
        var i = 0
        while (true) {
            let childIndex = NODE_SIZE * i + 1
            if (childIndex > size - 1) {
                break
            }

            let min = getMinIndex(childIndex)
            if (!(data[min].endTime < data[i].endTime)) {
                break
            }
            (data[min], data[i]) = (data[i], data[min])
            i = min
        }
    }

    private func getMinIndex(index: Int64) {
        var min = index
        for (i in (index + 1)..(index + NODE_SIZE)) {
            if (i < size && data[i].endTime < data[min].endTime) {
                min = i
            }
        }
        return min
    }
}

/**
 * PushResult 类型定义了将元素推入 buffer[index] 的结果：
 * - BlockDone: 缓冲区已满
 * - Conflict: 另一个线程已将元素放入 buffer[index]
 * - Succeed: 成功将元素发送到 buffer[index]
 */
enum PushResult {
    | BlockDone
    | Conflict
    | Succeed
}

/**
 * PopResult 类型定义了获取块头部元素的结果：
 * - BlockDone: 块中的所有元素都已被消费
 * - NoEntry: 块中没有元素
 * - Element(E): 成功获取到块头部的元素
 */
enum PopResult {
    | BlockDone
    | NoEntry
    | Element(RTimer)
}

/**
 * TimerBlock 负责存储元素，并包含对元素的访问等操作。
 */
class TimerBlock {
    let isExtended = AtomicBool(false) // mark whether the Block should be extended
    let next = AtomicOptionReference<TimerBlock>()
    private let allocated = AtomicInt64(0) // index of the entry for sending next element.
    let committed = AtomicInt64(0) // justifies whether there is unfinished senders.
    let reserved = AtomicInt64(0) // index of the entry for getting next element.
    let buffer = unsafe { Array<RTimer>(TIMER_BLOCK_BUFFER_SIZE, repeat: zeroValue<RTimer>()) } // buffer for saving the elements

    TimerBlock(let version: UInt64) {}

    func push(element: RTimer): Bool {
        if (allocated.load() >= TIMER_BLOCK_BUFFER_SIZE) {
            return false
        }

        let index = allocated.fetchAdd(1)

        if (index >= TIMER_BLOCK_BUFFER_SIZE) {
            return false
        }

        buffer[index] = element
        committed.fetchAdd(1)

        return true
    }

    func pop(): PopResult {
        while (true) {
            let index = reserved.load()

            if (index >= TIMER_BLOCK_BUFFER_SIZE) {
                return BlockDone
            }

            let currentCommitted = committed.load()
            if (currentCommitted != TIMER_BLOCK_BUFFER_SIZE) {
                if (currentCommitted != allocated.load()) {
                    continue
                }
            }

            if (index == currentCommitted) {
                return NoEntry
            }

            if (reserved.compareAndSwap(index, index + 1)) {
                let elem = Element(buffer[index])
                buffer[index] = unsafe { zeroValue<RTimer>() }
                return elem
            }
        }

        return BlockDone
    }

    func front(): PopResult {
        while (true) {
            let index = reserved.load()

            if (index >= TIMER_BLOCK_BUFFER_SIZE) {
                return BlockDone
            }

            let currentCommitted = committed.load()
            if (currentCommitted != TIMER_BLOCK_BUFFER_SIZE) {
                if (currentCommitted != allocated.load()) {
                    continue
                }
            }

            if (index == currentCommitted) {
                return NoEntry
            }

            return Element(buffer[index])
        }

        return BlockDone
    }
}

class TimerQueue {
    private let front: AtomicReference<TimerBlock>
    private let rear: AtomicReference<TimerBlock>

    init() {
        let block = TimerBlock(0)
        front = AtomicReference<TimerBlock>(block)
        rear = AtomicReference<TimerBlock>(block)
    }

    func add(element: RTimer) {
        while (true) {
            let tailBlock = rear.load()
            if (tailBlock.push(element)) {
                return
            }
            newBlock(tailBlock, rear)
        }
    }

    func remove(): Option<RTimer> {
        while (true) {
            let headBlock = front.load()
            match (headBlock.pop()) {
                case BlockDone =>
                    if (!nextBlock(headBlock, front, rear)) {
                        return None
                    }
                case NoEntry => break
                case Element(e) => return Some(e)
            }
        }
        return None
    }

    func peek(): Option<RTimer> {
        while (true) {
            let headBlock = front.load()
            match (headBlock.front()) {
                case Element(e) => return Some(e)
                case NoEntry => break
                case BlockDone =>
                    if (!nextBlock(headBlock, front, rear)) {
                        break
                    }
            }
        }
        return None
    }

    func isEmpty(): Bool {
        peek().isNone()
    }
}

func newBlock(tailBlock: TimerBlock, tail: AtomicReference<TimerBlock>): Unit {
    if (!tailBlock.isExtended.compareAndSwap(false, true)) {
        while (tailBlock.next.load().isNone()) {}
        return
    }

    let newBlock = TimerBlock(tailBlock.version + 1)
    tailBlock.next.store(newBlock)
    tail.store(newBlock)
}

func nextBlock(headBlock: TimerBlock, head: AtomicReference<TimerBlock>, tail: AtomicReference<TimerBlock>): Bool {
    if (!refEq(head.load(), headBlock)) {
        return true
    }
    if (let Some(next) <- headBlock.next.load()) {
        while (refEq(headBlock, tail.load())) {}
        head.compareAndSwap(headBlock, next)
        return true
    }
    return false
}

class TimerList {
    private var _data: Array<RTimer>
    private var _size: Int64

    init() {
        _data = Array<RTimer>(TIMER_LIST_DEFAULT_CAPACITY, repeat: unsafe { zeroValue<RTimer>() })
        _size = 0
    }

    func add(element: RTimer): Unit {
        if (_size == _data.size) {
            grow(_size + 1)
        }
        _data[_size] = element
        _size++
    }

    // This func do not have range check, do not call this func out of range
    func remove(at!: Int64): RTimer {
        let len: Int64 = _size - at - 1
        let removed = _data[at]
        _data.copyTo(_data, at + 1, at, len)
        _data[_size - 1] = unsafe { zeroValue<RTimer>() }
        _size--
        return removed
    }

    // This func do not have range check, do not call this func out of range
    operator func [](index: Int64): RTimer {
        return this._data[index]
    }

    // This func do not have range check, do not call this func out of range
    operator func [](index: Int64, value!: RTimer): Unit {
        _data[index] = value
    }

    func isEmpty(): Bool {
        return _size == 0
    }

    prop size: Int64 {
        get() {
            return _size
        }
    }

    private func grow(minCapacity: Int64, startIndex!: Int64 = 0): Unit {
        let oldCapacity: Int64 = _data.size
        var newCapacity: Int64 = oldCapacity + (oldCapacity >> 1)
        if (newCapacity < minCapacity) {
            newCapacity = minCapacity
        }
        let newArr: Array<RTimer> = Array<RTimer>(newCapacity, repeat: unsafe { zeroValue<RTimer>() })
        _data.copyTo(newArr, 0, startIndex, _size)
        _data = newArr
    }
}
