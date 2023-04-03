begin try create table wsrep_cluster_members (node_uuid char(36) not null, cluster_uuid char(36) not null, node_name char(32) not null, node_incoming_address varchar(256) not null, primary key (node_uuid)) engine InnoDB end try begin catch if error_number() != 2714 throw; end catch;
begin try create table wsrep_cluster_members_history (node_uuid char(36) not null, cluster_uuid char(36) not null, last_view_id bigint not null, last_view_seqno bigint not null, node_name char(32) not null, node_incoming_address varchar(256) not null, primary key (node_uuid)) engine InnoDB end try begin catch if error_number() != 2714 throw; end catch;
begin try create table wsrep_streaming_log (node_uuid char(36) not null, trx_id bigint not null, seqno bigint not null, flags int not null, frag varbinary(max) not null, primary key (node_uuid, trx_id, seqno)) engine InnoDB end try begin catch if error_number() != 2714 throw; end catch;
delete from wsrep_cluster_members;
drop table wsrep_cluster_members;
drop table wsrep_cluster_members_history;
drop table wsrep_streaming_log;
