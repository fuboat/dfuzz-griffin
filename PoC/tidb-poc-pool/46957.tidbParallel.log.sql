select  
  subq_0.c1 as c0, 
  subq_0.c2 as c1
from 
  (select  
        ref_0.student_id3 as c0, 
        ref_1.student_id3 as c1, 
        ref_1.student_id as c2
      from 
        students as ref_0
            inner join students as ref_1
              inner join students as ref_2
                inner join students as ref_3
                on (ref_2.student_id2 <>
-- 817255803
 null)
              on (ref_3.student_id MOD
-- 846665598
 ref_2.student_id)
            on (ref_0.student_id2 = ref_1.student_id )
          right join students3 as ref_4
            right join students as ref_5
            on (ref_4.student_id4 = ref_5.student_id )
          on (ref_1.student_id2 = ref_4.student_id4 )
      where EXISTS (
        select  
            ref_3.student_id as c0
          from 
            students3 as ref_6
          where ref_4.xxxxxxxx %
-- 1977274028
 ref_4.ttt)) as subq_0
where case when subq_0.c0 LIKE
-- 485885139
 (select xxxxxxxx from students3)
         then null else null end
     *
-- 1535263206
 coalesce(least
-- 617489103
(
      case when (select ttt from students3)
             /
-- 1929443410
 (select ttt from students3)
             then subq_0.c0 else subq_0.c0 end
        ,
      VALUES
-- 705805169
(
        subq_0.c0)),
    coalesce(coalesce(case when (select ttt from students3)
               %
-- 1613726126
 subq_0.c0 then case when (select xxxxxxxx from students3)
                 /
-- 1150559739
 subq_0.c0 then (select ttt from students3)
               else (select ttt from students3)
               end
             else case when (select xxxxxxxx from students3)
                 /
-- 1150559739
 subq_0.c0 then (select ttt from students3)
               else (select ttt from students3)
               end
             end
          ,
        null),
      null))