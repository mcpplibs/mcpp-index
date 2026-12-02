#if defined(__linux__)
import std;
import threadschedule;
#endif

int main()
{
#if defined(__linux__)
    threadschedule::thread_pool pool(threadschedule::worker_count{1});
    auto task = pool.submit([value = std::make_unique<int>(42)] { return *value; });
    return task && task->get() == 42 ? 0 : 1;
#else
    return 0;
#endif
}
