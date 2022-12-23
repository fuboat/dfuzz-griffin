select  
  ref_0.student_id4 as c0, 
  ref_0.student_id4 as c1, 
  nullif(subq_0.c0,
    subq_0.c0) as c2, 
  ref_0.student_id4 as c3, 
  ref_0.xxxxxxxx as c4, 
  subq_0.c2 as c5, 
  subq_0.c0 as c6, 
  subq_0.c2 as c7, 
  TRUNCATE
-- 1725589129
(
    ref_0.ttt,
    ref_0.student_id4) as c8
from 
  students3 as ref_0
    left join (select  
          case when ref_1.student_id2 |
-- 1355136414
 ref_1.student_id2 then ref_2.ttt else ref_2.ttt end
             as c0, 
          ref_1.student_id2 as c1, 
          ref_2.xxxxxxxx as c2
        from 
          students as ref_1
              inner join students3 as ref_2
                inner join students as ref_3
                on (ref_3.student_id MOD
-- 1493948634
 ref_2.ttt)
              on (ref_3.student_id |
-- 43383731
 ref_2.xxxxxxxx)
            inner join students3 as ref_4
            on (ref_4.xxxxxxxx LIKE
-- 2012444768
 ref_4.student_id4)
        where ref_3.student_id >=
-- 904402852
 ref_2.xxxxxxxx) as subq_0
    on (ref_0.ttt MOD
-- 254712913
 ref_0.ttt)
where (case when EXISTS (
        select  
            (select student_id4 from students3)
               as c0, 
            (select student_id4 from students3)
               as c1, 
            ref_5.ttt as c2, 
            ref_5.xxxxxxxx as c3, 
            ref_5.xxxxxxxx as c4, 
            subq_0.c0 as c5, 
            18 as c6, 
            subq_0.c0 as c7, 
            29 as c8, 
            ref_5.ttt as c9, 
            ref_5.ttt as c10, 
            subq_0.c2 as c11, 
            (select ttt from students3)
               as c12, 
            ref_5.ttt as c13, 
            ref_0.ttt as c14, 
            ref_5.ttt as c15, 
            subq_0.c1 as c16, 
            ref_5.ttt as c17, 
            ref_0.ttt as c18
          from 
            students3 as ref_5
          where ref_5.xxxxxxxx <>
-- 1349933399
 subq_0.c0) then ref_0.student_id4 else ref_0.student_id4 end
       MOD
-- 1493948634
 ref_0.ttt) 
  and (((VALUES
-- 337765501
(
          ref_0.ttt) *
-- 1103762797
 ref_0.xxxxxxxx) 
      and ((((ref_0.ttt is NULL) 
            or (84 ^
-- 893764120
 subq_0.c2)) 
          or ((ref_0.xxxxxxxx is not NULL) 
            and (subq_0.c0 !=
-- 960657146
 ref_0.xxxxxxxx))) 
        or ((subq_0.c1 AND
-- 1361039674
 subq_0.c1) 
          or (ref_0.student_id4 is NULL)))) 
    or (ref_0.student_id4 is NULL))