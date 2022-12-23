select  
  subq_0.c0 as c0, 
  subq_0.c1 as c1, 
  (select student_id from students)
     as c2, 
  subq_0.c0 as c3, 
  subq_0.c1 as c4, 
  (select student_id4 from students3)
     as c5, 
  subq_0.c0 as c6, 
  case when subq_0.c2 *
-- 2042173528
 nullif(null,
        null) then subq_0.c2 else subq_0.c2 end
     as c7, 
  subq_0.c1 as c8, 
  subq_0.c1 as c9, 
  subq_0.c2 as c10, 
  subq_0.c0 as c11
from 
  (select  
        ref_0.student_id4 as c0, 
        ref_2.xxxxxxxx as c1, 
        ref_0.xxxxxxxx as c2
      from 
        students3 as ref_0
              inner join students3 as ref_1
              on (ref_1.student_id4 XOR
-- 214472154
 ref_0.xxxxxxxx)
            right join students3 as ref_2
              inner join students3 as ref_3
              on (ref_2.xxxxxxxx >
-- 418775270
 ref_3.student_id4)
            on ((ref_0.student_id4 OR
-- 212993805
 ref_3.student_id4) 
                and (ref_2.ttt %
-- 1341300260
 ref_0.student_id4))
          left join students3 as ref_4
            inner join students3 as ref_5
              left join students as ref_6
              on (ref_5.ttt <>
-- 580149776
 (select student_id from students)
                    )
            on (ref_6.student_id2 |
-- 77162161
 66)
          on ((ref_5.xxxxxxxx &&
-- 535855657
 ref_3.ttt) 
              and ((select student_id from students)
                   is not NULL))
      where ref_3.xxxxxxxx !=
-- 1021918746
 null) as subq_0
where ((subq_0.c2 is NULL) 
    and (((subq_0.c0 /
-- 506059129
 (select ttt from students3)
            ) 
        or ((((subq_0.c0 ||
-- 708956831
 null) 
              and ((1<>1))) 
            or (null =
-- 1348601478
 null)) 
          and (((1<>1)) 
            and ((((select ttt from students3)
                     *
-- 65767522
 subq_0.c0) 
                and (subq_0.c2 *
-- 1952822940
 subq_0.c0)) 
              and ((select ttt from students3)
                   /
-- 914576914
 subq_0.c2))))) 
      and (((subq_0.c0 *
-- 2006254466
 (select ttt from students3)
              ) 
          and (EXISTS (
            select  
                subq_0.c1 as c0
              from 
                students as ref_7
              where subq_0.c1 AND
-- 487609464
 ref_7.student_id2))) 
        or (EXISTS (
          select  
              ref_8.student_id4 as c0, 
              subq_0.c1 as c1, 
              ref_8.ttt as c2, 
              subq_0.c0 as c3
            from 
              students3 as ref_8
            where (1=1)))))) 
  or ((case when null &
-- 140921664
 (select ttt from students3)
             then VALUES
-- 1232549909
(
          subq_0.c0) else VALUES
-- 1232549909
(
          subq_0.c0) end
         XOR
-- 1894120867
 subq_0.c0) 
    or (subq_0.c2 is not NULL))