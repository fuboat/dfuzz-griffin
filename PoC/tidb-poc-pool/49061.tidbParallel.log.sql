select  
  (select student_id3 from students)
     as c0, 
  subq_0.c3 as c1
from 
  (select  
        ref_4.xxxxxxxx as c0, 
        ref_5.student_id3 as c1, 
        ref_3.student_id as c2, 
        ref_5.student_id as c3
      from 
        students3 as ref_0
            left join students as ref_1
              inner join students3 as ref_2
              on ((1<>1))
            on (ref_0.ttt <>
-- 385343174
 ref_0.ttt)
          inner join students as ref_3
              left join students3 as ref_4
              on (ref_3.student_id = ref_4.student_id4 )
            inner join students as ref_5
            on (ref_3.student_id is not NULL)
          on (ref_0.student_id4 /
-- 737131575
 ref_5.student_id3)
      where (select ttt from students3)
           =
-- 779978004
 ref_0.student_id4) as subq_0
where case when nullif((select ttt from students3)
          ,
        JSON_MERGE_PRESERVE
-- 1469157086
(
          null,
          subq_0.c0)) MOD
-- 849857196
 null then (select ttt from students3)
       else (select ttt from students3)
       end
     MOD
-- 849857196
 VALUES
-- 1251618753
(
    subq_0.c0)