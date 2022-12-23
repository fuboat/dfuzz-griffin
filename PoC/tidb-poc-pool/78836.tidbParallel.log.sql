select  
  subq_0.c2 as c0, 
  FORMAT_BYTES
-- 1705632563
(
    case when (subq_0.c4 OR
-- 873524566
 subq_0.c0) 
        or ((subq_0.c3 ||
-- 927376882
 subq_0.c4) 
          or ((select student_id4 from students3)
               OR
-- 1106059479
 subq_0.c1)) then subq_0.c6 else subq_0.c6 end
      ) as c1
from 
  (select  
        ref_2.student_id as c0, 
        ref_1.student_id4 as c1, 
        ref_1.student_id4 as c2, 
        ref_0.ttt as c3, 
        ref_0.xxxxxxxx as c4, 
        ref_7.student_id as c5, 
        ref_3.student_id3 as c6, 
        ref_0.student_id4 as c7
      from 
        students3 as ref_0
            right join students3 as ref_1
              inner join students as ref_2
                  inner join students as ref_3
                  on ((((1<>1)) 
                        and ((1<>1))) 
                      or (ref_2.student_id3 is NULL))
                inner join students as ref_4
                on (null !=
-- 336465782
 null)
              on (ref_3.student_id3 &&
-- 2007905771
 ref_1.xxxxxxxx)
            on (((((1=1)) 
                    and (ref_4.student_id2 LIKE
-- 1722060049
 ref_0.ttt)) 
                  and (EXISTS (
                    select  
                        ref_4.student_id2 as c0, 
                        ref_1.student_id4 as c1
                      from 
                        students as ref_5
                      where 62 is not NULL))) 
                or ((ref_1.ttt ^
-- 452456682
 ref_0.xxxxxxxx) 
                  or ((((select ttt from students3)
                           >
-- 846942590
 ref_1.xxxxxxxx) 
                      or ((1<>1))) 
                    and (EXISTS (
                      select  
                          ref_6.xxxxxxxx as c0, 
                          ref_3.student_id2 as c1, 
                          ref_4.student_id3 as c2, 
                          ref_1.xxxxxxxx as c3, 
                          (select student_id4 from students3)
                             as c4, 
                          ref_0.student_id4 as c5
                        from 
                          students3 as ref_6
                        where ref_6.xxxxxxxx is NULL)))))
          inner join students as ref_7
          on (ref_2.student_id OR
-- 70788355
 null)
      where ref_1.xxxxxxxx &
-- 2040651434
 ref_1.xxxxxxxx) as subq_0
where case when nullif(subq_0.c1,
        subq_0.c6) &&
-- 270744729
 subq_0.c2 then subq_0.c1 else subq_0.c1 end
     >
-- 1371499336
 case when subq_0.c3 <
-- 706043324
 subq_0.c2 then VALUES
-- 782630773
(
      subq_0.c3) else VALUES
-- 782630773
(
      subq_0.c3) end
    