#include "event_manager/database/post.hpp"
#include "event_manager/errors/entity_not_found.hpp"

#include <boost/uuid/uuid.hpp>
#include <boost/uuid/uuid_generators.hpp>
#include <boost/uuid/uuid_io.hpp>

namespace event_manager::database
{
    post::post(
      const ::database::mysql::context & mysql_context
    ) :
        _context{mysql_context}
    {}

    std::string post::create_event(
        const model::creator_schema& schema
    ) const
    {
        auto uuid = boost::uuids::to_string(boost::uuids::random_generator{}());

        auto insert_query = ::database::mysql::insert<sql::model::obspher::events>{_context.events_table()}
            .column<sql::model::obspher::events::uuid>(uuid)
            .column<sql::model::obspher::events::user_id>(schema.user_id())
            .column<sql::model::obspher::events::event_type>(model::event_type_to_string(schema.type()))
            .column<sql::model::obspher::events::type_id>(schema.type_id())
            .column<sql::model::obspher::events::entity_id>(schema.entity_id())
            .column<sql::model::obspher::events::created_at>(std::chrono::system_clock::now());

        if (schema.description().has_value())
        {
            insert_query.column<sql::model::obspher::events::description>(schema.description().value());
        }

        insert_query();

        return uuid;
    }

    void post::create_status
    (
        unsigned int event_id,
        unsigned int user_id,
        model::event_status::type status_type
    ) const
    {
        ::database::mysql::insert<sql::model::obspher::event_status>{_context.event_status_table()}
            .column<sql::model::obspher::event_status::event_id>(event_id)
            .column<sql::model::obspher::event_status::user_id>(user_id)
            .column<sql::model::obspher::event_status::status>(event_manager::model::event_status::event_status_type_to_string(status_type))
            .column<sql::model::obspher::event_status::created_at>(std::chrono::system_clock::now())
        ();
    }
}
