select  
  case when (ref_2.student_id4 <>
-- 460855525
 ref_0.ttt) 
      or (ref_0.ttt is not NULL) then ref_2.student_id4 else ref_2.student_id4 end
     as c0, 
  ref_0.student_id4 as c1, 
  ref_3.xxxxxxxx as c2, 
  subq_2.c0 as c3, 
  subq_0.c0 as c4, 
  ref_0.ttt as c5, 
  ref_1.student_id2 as c6, 
  case when null <>
-- 210952087
 subq_0.c0 then ref_2.xxxxxxxx else ref_2.xxxxxxxx end
     as c7, 
  ref_3.ttt as c8, 
  ref_3.xxxxxxxx as c9, 
  case when (1<>1) then subq_0.c0 else subq_0.c0 end
     as c10
from 
  students3 as ref_0
          left join students as ref_1
            left join students3 as ref_2
            on (ref_2.ttt LIKE
-- 1140693564
 ref_1.student_id3)
          on (12 <=
-- 1620059940
 null)
        right join students3 as ref_3
        on (ref_1.student_id = ref_3.student_id4 )
      inner join (select  
            ref_4.xxxxxxxx as c0, 
            ref_4.ttt as c1, 
            (select student_id2 from students)
               as c2
          from 
            students3 as ref_4
          where ref_4.xxxxxxxx /
-- 1546136024
 ref_4.xxxxxxxx) as subq_0
      on (ref_1.student_id3 = subq_0.c2 )
    inner join (select  
          subq_1.c0 as c0
        from 
          (select  
                ref_5.student_id2 as c0, 
                ref_5.student_id3 as c1, 
                ref_5.student_id as c2, 
                ref_5.student_id as c3, 
                ref_5.student_id2 as c4, 
                ref_5.student_id3 as c5, 
                ref_5.student_id as c6
              from 
                students as ref_5
              where EXISTS (
                select  
                    ref_6.student_id2 as c0, 
                    ref_5.student_id3 as c1, 
                    (select ttt from students3)
                       as c2, 
                    (select student_id4 from students3)
                       as c3
                  from 
                    students as ref_6
                  where (select ttt from students3)
                       !=
-- 1208622409
 null)) as subq_1
        where null ||
-- 1088709635
 subq_1.c4) as subq_2
    on (subq_0.c1 &&
-- 1360357987
 ref_3.ttt)
where VALUES
-- 176211323
(
    subq_0.c1) XOR
-- 1488641889
 subq_0.c1