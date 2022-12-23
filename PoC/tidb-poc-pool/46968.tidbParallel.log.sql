select  
  subq_0.c10 as c0, 
  subq_0.c15 as c1
from 
  (select  
          ref_1.student_id2 as c0, 
          ref_2.student_id4 as c1, 
          50 as c2, 
          ref_1.student_id as c3, 
          case when (null =
-- 476667372
 ref_2.xxxxxxxx) 
              and (ref_2.ttt AND
-- 484238046
 ref_2.ttt) then (select student_id2 from students)
               else (select student_id2 from students)
               end
             as c4, 
          ref_2.xxxxxxxx as c5, 
          ref_1.student_id3 as c6, 
          ref_1.student_id as c7, 
          ref_2.student_id4 as c8, 
          (select student_id3 from students)
             as c9, 
          ref_1.student_id as c10, 
          ref_2.student_id4 as c11, 
          ref_1.student_id2 as c12, 
          ref_1.student_id3 as c13, 
          ref_1.student_id2 as c14, 
          48 as c15, 
          ref_0.student_id as c16, 
          ref_1.student_id3 as c17, 
          ref_1.student_id as c18, 
          ref_2.xxxxxxxx as c19
        from 
          students as ref_0
            left join students as ref_1
              right join students3 as ref_2
              on (EXISTS (
                  select distinct 
                      ref_3.ttt as c0, 
                      (select student_id from students)
                         as c1, 
                      ref_1.student_id3 as c2, 
                      ref_1.student_id2 as c3, 
                      ref_3.ttt as c4
                    from 
                      students3 as ref_3
                    where (1=1)))
            on (((1<>1)) 
                or (((ref_2.ttt %
-- 1801979802
 ref_2.ttt) 
                    and ((1=1))) 
                  or (EXISTS (
                    select  
                        ref_1.student_id3 as c0, 
                        ref_1.student_id3 as c1, 
                        ref_4.ttt as c2, 
                        ref_4.xxxxxxxx as c3, 
                        (select student_id4 from students3)
                           as c4, 
                        ref_1.student_id as c5
                      from 
                        students3 as ref_4
                      where ref_4.ttt is NULL))))
        where ref_0.student_id XOR
-- 1584710873
 ref_2.xxxxxxxx) as subq_0
    right join (select  
          ref_8.student_id2 as c0, 
          ref_5.student_id3 as c1, 
          ref_6.student_id4 as c2, 
          ref_5.student_id3 as c3, 
          ref_5.student_id as c4, 
          ref_6.xxxxxxxx as c5
        from 
          students as ref_5
            inner join students3 as ref_6
                inner join students as ref_7
                on ((1<>1))
              right join students as ref_8
              on (ref_6.xxxxxxxx OR
-- 1051858969
 ref_6.ttt)
            on ((ref_6.xxxxxxxx <
-- 502278611
 ref_6.xxxxxxxx) 
                or (ref_6.xxxxxxxx =
-- 1389867269
 ref_5.student_id2))
        where ref_6.ttt ^
-- 2069110699
 ref_6.xxxxxxxx) as subq_1
    on (subq_0.c4 = subq_1.c0 )
where subq_0.c16 ||
-- 927376882
 VALUES
-- 925357509
(
    subq_1.c5)