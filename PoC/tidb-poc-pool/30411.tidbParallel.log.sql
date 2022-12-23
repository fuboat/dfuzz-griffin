select  
  SUBDATE
-- 1973914398
(
    subq_2.c0,
    ref_2.ttt) as c0, 
  (select student_id3 from students)
     as c1, 
  FROM_UNIXTIME
-- 259488863
(
    ref_5.xxxxxxxx,
    subq_1.c2) as c2, 
  case when ((select xxxxxxxx from students3)
           >=
-- 624549797
 ref_2.xxxxxxxx) 
      and (subq_1.c1 LIKE
-- 1472576335
 subq_1.c1) then ref_5.ttt else ref_5.ttt end
     as c3, 
  ref_5.student_id4 as c4, 
  ref_5.student_id4 as c5, 
  subq_1.c1 as c6
from 
  (select  
            ref_0.student_id3 as c0
          from 
            students as ref_0
          where EXISTS (
            select  
                ref_0.student_id2 as c0, 
                ref_1.student_id3 as c1, 
                ref_0.student_id2 as c2
              from 
                students as ref_1
              where (null >
-- 1197352298
 ref_0.student_id2) 
                or (ref_0.student_id3 !=
-- 1365180540
 ref_0.student_id2))) as subq_0
      inner join students3 as ref_2
      on (subq_0.c0 = ref_2.student_id4 )
    right join (select  
              ref_3.student_id3 as c0, 
              ref_3.student_id2 as c1, 
              ref_4.student_id2 as c2
            from 
              students as ref_3
                inner join students as ref_4
                on (ref_3.student_id3 = ref_4.student_id )
            where (1<>1)) as subq_1
        right join students3 as ref_5
        on ((1=1))
      right join (select  
            ref_6.xxxxxxxx as c0, 
            ref_6.ttt as c1
          from 
            students3 as ref_6
              inner join students3 as ref_7
              on (ref_7.student_id4 &&
-- 2114738097
 ref_7.student_id4)
          where ref_6.student_id4 is not NULL) as subq_2
      on ((subq_1.c2 <=
-- 201305624
 (select xxxxxxxx from students3)
              ) 
          and (22 is not NULL))
    on (subq_0.c0 = ref_5.student_id4 )
where ((subq_1.c2 =
-- 1414829150
 ref_2.student_id4) 
    or (case when subq_1.c2 is NULL then subq_2.c1 else subq_2.c1 end
         <=
-- 1308044878
 ELT
-- 701539807
(
        subq_2.c1,
        JSON_QUOTE
-- 891528784
(
          case when ((ref_2.ttt *
-- 378409503
 subq_2.c1) 
                or (ref_5.student_id4 !=
-- 35005211
 ref_2.xxxxxxxx)) 
              and (ref_2.xxxxxxxx &&
-- 160051528
 ref_2.xxxxxxxx) then ref_5.xxxxxxxx else ref_5.xxxxxxxx end
            )))) 
  and (ref_5.ttt >=
-- 1411154259
 subq_2.c1)