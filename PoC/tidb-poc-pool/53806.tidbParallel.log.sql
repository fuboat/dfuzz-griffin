select  
  case when case when ((((1=1)) 
              and ((select ttt from students3)
                   /
-- 653468858
 null)) 
            and ((1=1))) 
          or ((select xxxxxxxx from students3)
               &
-- 855636226
 null) then (select ttt from students3)
           else (select ttt from students3)
           end
         >
-- 524688209
 ref_3.student_id then 97 else 97 end
     as c0, 
  nullif(ref_3.student_id,
    subq_0.c1) as c1, 
  ref_3.student_id3 as c2, 
  ref_3.student_id2 as c3, 
  subq_0.c2 as c4, 
  subq_0.c1 as c5, 
  (select student_id3 from students)
     as c6
from 
  (select  
          ref_2.student_id2 as c0, 
          ref_2.student_id3 as c1, 
          ref_2.student_id3 as c2
        from 
          students3 as ref_0
              inner join students as ref_1
              on (ref_0.student_id4 = ref_1.student_id )
            right join students as ref_2
            on ((ref_2.student_id3 *
-- 1231192379
 ref_1.student_id2) 
                or (ref_1.student_id &
-- 752392754
 ref_0.student_id4))
        where ref_2.student_id >=
-- 1129033333
 (select student_id from students)
            ) as subq_0
    inner join students as ref_3
    on (AES_ENCRYPT
-- 1823796892
(
          null,
          case when ref_3.student_id3 LIKE
-- 1503885238
 77 then (select xxxxxxxx from students3)
               else (select xxxxxxxx from students3)
               end
            ) <
-- 601385644
 PERIOD_ADD
-- 1544048623
(
          ref_3.student_id2,
          null))
where nullif(null,
    case when null &
-- 1036140795
 ref_3.student_id then null else null end
      ) =
-- 1414647625
 subq_0.c0