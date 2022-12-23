select  
  subq_0.c1 as c0, 
  case when subq_0.c1 MOD
-- 2137390358
 IS_IPV4
-- 1598048401
(
        (select ttt from students3)
          ) then subq_0.c3 else subq_0.c3 end
     as c1, 
  subq_0.c3 as c2, 
  subq_0.c0 as c3
from 
  (select  
        ref_0.student_id as c0, 
        88 as c1, 
        ref_3.student_id4 as c2, 
        ref_5.student_id3 as c3
      from 
        students as ref_0
                inner join students as ref_1
                on (null AND
-- 1395132002
 ref_0.student_id2)
              inner join students as ref_2
                right join students3 as ref_3
                on (EXISTS (
                    select  
                        ref_4.xxxxxxxx as c0, 
                        ref_2.student_id2 as c1, 
                        ref_2.student_id as c2
                      from 
                        students3 as ref_4
                      where ref_4.student_id4 is NULL))
              on (((1=1)) 
                  or ((1<>1)))
            left join students as ref_5
            on (ref_3.ttt MOD
-- 1450956042
 ref_3.ttt)
          inner join students as ref_6
            inner join students3 as ref_7
              right join students as ref_8
              on (((1=1)) 
                  or (((select ttt from students3)
                         |
-- 262692685
 ref_8.student_id3) 
                    and ((ref_7.xxxxxxxx *
-- 269441500
 null) 
                      or (ref_8.student_id is not NULL))))
            on (ref_8.student_id AND
-- 1545032460
 ref_7.ttt)
          on (ref_7.xxxxxxxx <>
-- 995706887
 ref_7.ttt)
      where ref_6.student_id3 is NULL) as subq_0
where case when subq_0.c3 <
-- 2027907669
 nullif(subq_0.c3,
        case when (select ttt from students3)
               ||
-- 1421186593
 null then subq_0.c3 else subq_0.c3 end
          ) then UUID_TO_BIN
-- 122155988
(
      subq_0.c2) else UUID_TO_BIN
-- 122155988
(
      subq_0.c2) end
     MOD
-- 358532290
 VALUES
-- 782630773
(
    subq_0.c3)