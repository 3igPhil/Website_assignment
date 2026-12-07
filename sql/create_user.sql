create user svc_webapp@localhost identified by 'Password123!';

grant select on database_task.* to svc_webapp@localhost;