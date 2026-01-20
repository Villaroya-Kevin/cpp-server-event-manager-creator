#ifndef EVENT_MANAGER_DATABASE_CONTEXT_HPP
#define EVENT_MANAGER_DATABASE_CONTEXT_HPP 

#include "database/mysql.hpp"
#include "sql/model/obspher.hpp"

#include "database/mongodb/context.hpp"

namespace event_manager::database
{
    struct context final
    {
    private:
        ::database::mysql::table _events_table;
        ::database::mysql::table _event_status_table;
        ::database::mysql::table _orders_table;
        ::database::mysql::table _anomalies_vehicle_table;
        ::database::mysql::table _anomalies_transport_table;
        ::database::mysql::table _declarative_type_table;

    public:
        const ::database::mysql::table& event_status_table() const { return _event_status_table; }
        const ::database::mysql::table& events_table() const { return _events_table; }
        const ::database::mysql::table& orders_table() const { return _orders_table; }
        const ::database::mysql::table& anomalies_vehicle_table() const { return _anomalies_vehicle_table; }
        const ::database::mysql::table& anomalies_transport_table() const { return _anomalies_transport_table; }
        const ::database::mysql::table& declarative_type_table() const { return _declarative_type_table; }

        explicit context(
            const ::database::mysql::context& mysql_context
        ) :
            _events_table{::database::mysql::table::create<sql::model::obspher::events>(mysql_context)},
            _event_status_table{::database::mysql::table::create<sql::model::obspher::event_status>(mysql_context)},
            _orders_table{::database::mysql::table::create<sql::model::obspher::orders>(mysql_context)},
            _anomalies_vehicle_table{::database::mysql::table::create<sql::model::obspher::anomalies_vehicle>(mysql_context)},
            _anomalies_transport_table{::database::mysql::table::create<sql::model::obspher::anomalies_transport>(mysql_context)},
            _declarative_type_table{::database::mysql::table::create<sql::model::obspher::declarative_type>(mysql_context)}
        {}
    };
}

#endif