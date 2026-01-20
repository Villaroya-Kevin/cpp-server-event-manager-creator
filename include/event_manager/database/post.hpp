#ifndef EVENT_MANAGER_DATABASE_POST_HPP
#define EVENT_MANAGER_DATABASE_POST_HPP

#include "event_manager/model/creator_schema.hpp"
#include "event_manager/database/context.hpp"

#include "database/mongodb/context.hpp"

namespace event_manager::database
{
    struct post final
    {
    public:
        explicit post(
            const ::database::mysql::context & mysql_context
        );

        std::string create_event
        (
            const model::creator_schema& schema
        ) const;

        void create_status(
            unsigned int event_id,
            unsigned int user_id,
            model::event_status::type status_type
        ) const;

    private:
        context _context;
    };

}

#endif