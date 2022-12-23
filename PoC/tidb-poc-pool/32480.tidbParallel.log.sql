select  
  coalesce(subq_0.c2,
    subq_0.c5) as c0, 
  case when subq_0.c3 is not NULL then subq_0.c7 else subq_0.c7 end
     as c1, 
  subq_0.c5 as c2, 
  coalesce(80,
    subq_0.c6) as c3, 
  subq_0.c1 as c4
from 
  (select  
        ref_1.xxxxxxxx as c0, 
        nullif(ref_1.xxxxxxxx,
          (select xxxxxxxx from students3)
            ) as c1, 
        ref_2.xxxxxxxx as c2, 
        coalesce(ref_3.xxxxxxxx,
          ref_0.xxxxxxxx) as c3, 
        VALUES
-- 944090200
(
          ref_2.xxxxxxxx) as c4, 
        ref_1.xxxxxxxx as c5, 
        ref_1.student_id4 as c6, 
        ref_2.student_id4 as c7, 
        ref_2.ttt as c8
      from 
        students3 as ref_0
              inner join students3 as ref_1
              on (ref_0.xxxxxxxx = ref_1.xxxxxxxx )
            inner join students3 as ref_2
            on (ref_0.student_id4 is NULL)
          inner join students3 as ref_3
            left join students as ref_4
            on (ref_3.xxxxxxxx |
-- 404726037
 ref_3.xxxxxxxx)
          on ((1=1))
      where (ref_0.xxxxxxxx is NULL) 
        or ((1=1))) as subq_0
where ((((1=1)) 
      or ((subq_0.c8 LIKE
-- 1563731245
 subq_0.c8) 
        or ((subq_0.c8 *
-- 933773484
 subq_0.c4) 
          and (subq_0.c8 XOR
-- 1203465657
 subq_0.c7)))) 
    and (EXISTS (
      select  
          subq_1.c0 as c0, 
          json_object
-- 1855485165
(
            subq_0.c3,
            subq_0.c6) as c1
        from 
          (select  
                subq_0.c6 as c0
              from 
                students as ref_5
              where (1<>1)) as subq_1
        where (((subq_0.c0 AND
-- 641888835
 (select xxxxxxxx from students3)
                  ) 
              and (subq_1.c0 |
-- 1148917313
 null)) 
            or (subq_0.c7 XOR
-- 1667134136
 subq_0.c1)) 
          and ((EXISTS (
              select  
                  subq_0.c0 as c0, 
                  ref_6.student_id3 as c1, 
                  ref_6.student_id2 as c2, 
                  subq_0.c5 as c3, 
                  subq_0.c0 as c4
                from 
                  students as ref_6
                where ((null MOD
-- 91464932
 subq_0.c4) 
                    or ((subq_0.c3 *
-- 1455660613
 subq_0.c2) 
                      or (subq_0.c2 |
-- 404726037
 subq_0.c2))) 
                  or (ref_6.student_id is not NULL))) 
            and (subq_0.c3 is not NULL))))) 
  and ((select student_id4 from students3)
       %
-- 212081925
 subq_0.c7)