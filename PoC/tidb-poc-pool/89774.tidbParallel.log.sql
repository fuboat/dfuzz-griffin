select  
  subq_2.c0 as c0, 
  ref_7.student_id4 as c1, 
  (select xxxxxxxx from students3)
     as c2, 
  ref_7.student_id4 as c3, 
  ref_9.student_id2 as c4, 
  ref_8.xxxxxxxx as c5, 
  subq_0.c2 as c6, 
  ref_7.student_id4 as c7, 
  subq_2.c1 as c8, 
  subq_1.c12 as c9, 
  length
-- 65351674
(
    subq_0.c7) as c10, 
  subq_0.c6 as c11, 
  subq_1.c5 as c12, 
  ref_7.ttt as c13, 
  ref_6.student_id3 as c14, 
  case when coalesce(ref_7.xxxxxxxx,
        subq_0.c10) *
-- 1848022578
 subq_1.c4 then subq_0.c15 else subq_0.c15 end
     as c15, 
  33 as c16
from 
  (select  
            ref_0.xxxxxxxx as c0, 
            (select student_id4 from students3)
               as c1, 
            ref_0.student_id4 as c2, 
            ref_0.ttt as c3, 
            ref_0.ttt as c4, 
            ref_1.student_id as c5, 
            88 as c6, 
            ref_0.xxxxxxxx as c7, 
            ref_1.student_id2 as c8, 
            (select ttt from students3)
               as c9, 
            ref_0.xxxxxxxx as c10, 
            ref_1.student_id as c11, 
            (select student_id3 from students)
               as c12, 
            ref_0.xxxxxxxx as c13, 
            ref_1.student_id3 as c14, 
            ref_0.student_id4 as c15
          from 
            students3 as ref_0
              inner join students as ref_1
              on ((ref_1.student_id2 <>
-- 545839767
 ref_1.student_id) 
                  or (ref_0.ttt XOR
-- 1894414408
 ref_0.xxxxxxxx))
          where ref_0.ttt =
-- 797005272
 ref_0.xxxxxxxx) as subq_0
      right join (select  
            ref_4.xxxxxxxx as c0, 
            ref_2.student_id3 as c1, 
            ref_4.student_id4 as c2, 
            ref_5.student_id2 as c3, 
            ref_5.student_id2 as c4, 
            ref_5.student_id2 as c5, 
            ref_5.student_id as c6, 
            ref_5.student_id as c7, 
            ref_4.ttt as c8, 
            ref_2.student_id2 as c9, 
            ref_5.student_id2 as c10, 
            ref_5.student_id2 as c11, 
            ref_3.student_id2 as c12, 
            ref_4.student_id4 as c13, 
            47 as c14, 
            ref_5.student_id as c15, 
            ref_3.student_id as c16, 
            ref_3.student_id3 as c17, 
            ref_3.student_id2 as c18, 
            ref_5.student_id2 as c19, 
            ref_2.student_id as c20, 
            ref_3.student_id2 as c21
          from 
            students as ref_2
                inner join students as ref_3
                  inner join students3 as ref_4
                  on (ref_4.xxxxxxxx !=
-- 1019875926
 ref_3.student_id2)
                on (ref_3.student_id3 >=
-- 464395013
 ref_3.student_id)
              left join students as ref_5
              on (ref_4.xxxxxxxx &&
-- 1445567796
 ref_4.student_id4)
          where (ref_4.xxxxxxxx >=
-- 467378989
 ref_4.ttt) 
            or ((select xxxxxxxx from students3)
                 <=
-- 427240128
 ref_4.xxxxxxxx)) as subq_1
      on (subq_0.c9 <>
-- 214552268
 (select xxxxxxxx from students3)
            )
    inner join students as ref_6
        left join students3 as ref_7
          inner join students3 as ref_8
            right join students as ref_9
            on (ref_9.student_id2 is not NULL)
          on (ref_8.xxxxxxxx /
-- 1240103994
 ref_9.student_id2)
        on ((1<>1))
      inner join (select  
            ref_10.xxxxxxxx as c0, 
            ref_10.xxxxxxxx as c1, 
            (select student_id4 from students3)
               as c2, 
            ref_10.xxxxxxxx as c3
          from 
            students3 as ref_10
          where ref_10.xxxxxxxx /
-- 367851507
 ref_10.ttt) as subq_2
      on (ref_8.student_id4 <
-- 700450376
 ref_8.xxxxxxxx)
    on ((select xxxxxxxx from students3)
           OR
-- 412097364
 subq_1.c0)
where (case when ref_9.student_id is NULL then VALUES
-- 1012304016
(
        subq_2.c2) else VALUES
-- 1012304016
(
        subq_2.c2) end
       <
-- 431211697
 subq_1.c8) 
  and ((1=1))