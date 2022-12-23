select  
  subq_0.c1 as c0, 
  subq_0.c0 as c1, 
  subq_1.c0 as c2, 
  subq_3.c3 as c3, 
  subq_3.c3 as c4, 
  subq_3.c1 as c5, 
  case when subq_3.c0 %
-- 756898537
 null then subq_3.c3 else subq_3.c3 end
     as c6, 
  subq_0.c1 as c7, 
  subq_1.c0 as c8, 
  subq_3.c2 as c9, 
  (select student_id2 from students)
     as c10, 
  subq_3.c4 as c11, 
  subq_0.c0 as c12
from 
  (select  
            ref_0.student_id4 as c0, 
            ref_0.xxxxxxxx as c1
          from 
            students3 as ref_0
              left join students as ref_1
                inner join students as ref_2
                  left join students as ref_3
                  on (null ^
-- 1272796157
 (select xxxxxxxx from students3)
                        )
                on ((select ttt from students3)
                       <=
-- 1369321801
 null)
              on (ref_0.xxxxxxxx OR
-- 1505193512
 ref_1.student_id3)
          where (ref_2.student_id >=
-- 114723506
 ref_2.student_id) 
            or ((select ttt from students3)
                 XOR
-- 37487770
 ref_0.xxxxxxxx)) as subq_0
      inner join (select distinct 
            ref_4.student_id3 as c0, 
            ref_4.student_id3 as c1
          from 
            students as ref_4
          where (select xxxxxxxx from students3)
               %
-- 2084420925
 ref_4.student_id2) as subq_1
      on (subq_1.c1 |
-- 1707746139
 subq_1.c0)
    right join (select  
          subq_2.c3 as c0, 
          subq_2.c12 as c1, 
          subq_2.c7 as c2, 
          subq_2.c11 as c3, 
          subq_2.c0 as c4, 
          subq_2.c5 as c5
        from 
          (select  
                ref_6.xxxxxxxx as c0, 
                (select student_id from students)
                   as c1, 
                ref_5.student_id3 as c2, 
                ref_5.student_id2 as c3, 
                ref_6.xxxxxxxx as c4, 
                ref_6.student_id4 as c5, 
                (select student_id2 from students)
                   as c6, 
                ref_5.student_id2 as c7, 
                ref_5.student_id2 as c8, 
                ref_6.xxxxxxxx as c9, 
                ref_5.student_id as c10, 
                ref_5.student_id3 as c11, 
                ref_6.xxxxxxxx as c12
              from 
                students as ref_5
                  right join students3 as ref_6
                  on ((null AND
-- 430253414
 ref_5.student_id3) 
                      or (ref_6.ttt MOD
-- 12260289
 ref_6.ttt))
              where ref_6.ttt =
-- 1562402336
 ref_5.student_id3) as subq_2
        where EXISTS (
          select  
              subq_2.c12 as c0, 
              10 as c1, 
              ref_8.student_id2 as c2, 
              ref_7.student_id as c3, 
              ref_9.student_id2 as c4
            from 
              students as ref_7
                  right join students as ref_8
                  on (subq_2.c8 ^
-- 2069110699
 (select ttt from students3)
                        )
                inner join students as ref_9
                on ((select ttt from students3)
                       >
-- 1046741222
 subq_2.c4)
            where null %
-- 1125898167
 null)) as subq_3
    on ((1=1))
where (((subq_3.c4 is NULL) 
      or ((subq_3.c4 ||
-- 1215828993
 (select ttt from students3)
            ) 
        or (DATEDIFF
-- 1069117832
(
            null,
            null) =
-- 1799878206
 subq_0.c1))) 
    and (case when subq_3.c1 <>
-- 1856669179
 subq_3.c1 then VALUES
-- 1675439379
(
          subq_3.c4) else VALUES
-- 1675439379
(
          subq_3.c4) end
         <
-- 1351797369
 subq_3.c5)) 
  or (null >=
-- 201690613
 sign
-- 1029344385
(
      subq_3.c3))