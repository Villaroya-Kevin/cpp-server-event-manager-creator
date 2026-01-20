#ifndef EVENT_MANAGER_CREATOR_HPP
#define EVENT_MANAGER_CREATOR_HPP

#include "event_manager/database/post.hpp"

namespace event_manager
{
    struct creator final
    {
    public:
        explicit creator(
            ::database::mysql::context const& mysql_context
        );

        std::string create_event(
            const model::creator_schema& schema
        ) const;

        void create_status(
            unsigned int event_id,
            unsigned int user_id,
            model::event_status::type status_type
        ) const;

    private:
        database::context _context;
        database::post _post;
    };
}

#endif