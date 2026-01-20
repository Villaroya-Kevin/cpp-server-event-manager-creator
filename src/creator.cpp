#include "event_manager/creator.hpp"
#include "mutex_manager/manager.hpp"

namespace event_manager
{
    creator::creator(
        ::database::mysql::context const& mysql_context
    ) :
        _context{mysql_context},
        _post{mysql_context}
    {}

    std::string creator::create_event
    (
        const model::creator_schema& schema
    ) const
    {
        return _post.create_event(schema);
    }

    void creator::create_status
    (
        unsigned int event_id,
        unsigned int user_id,
        model::event_status::type status_type
    ) const
    {
        _post.create_status(
            event_id,
            user_id,
            status_type
        );
    }
}
