select  
  ref_5.student_id2 as c0, 
  ref_5.student_id as c1, 
  subq_0.c0 as c2, 
  subq_0.c0 as c3, 
  ref_5.student_id2 as c4, 
  ref_5.student_id as c5, 
  ref_5.student_id2 as c6, 
  subq_0.c0 as c7, 
  subq_0.c1 as c8, 
  subq_0.c1 as c9
from 
  (select  
          ref_2.student_id as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id2 as c2
        from 
          students as ref_0
              left join students3 as ref_1
              on (ref_1.student_id4 XOR
-- 519810318
 null)
            right join students as ref_2
            on (ref_0.student_id = ref_2.student_id )
        where (EXISTS (
            select  
                ref_2.student_id as c0, 
                ref_2.student_id2 as c1, 
                ref_2.student_id2 as c2, 
                ref_2.student_id as c3, 
                ref_3.student_id3 as c4, 
                ref_0.student_id as c5, 
                ref_0.student_id as c6
              from 
                students as ref_3
              where (select ttt from students3)
                   ||
-- 2082204601
 ref_1.xxxxxxxx)) 
          or (EXISTS (
            select  
                ref_0.student_id2 as c0
              from 
                students as ref_4
              where ref_0.student_id2 is not NULL))) as subq_0
    right join students as ref_5
    on ((1=1))
where MOD
-- 1547910616
(
    subq_0.c1,
    (select ttt from students3)
      ) <
-- 1541665273
 case when (1<>1) then VALUES
-- 1777710648
(
      ref_5.student_id) else VALUES
-- 1777710648
(
      ref_5.student_id) end
    