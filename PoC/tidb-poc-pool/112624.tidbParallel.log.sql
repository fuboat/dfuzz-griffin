select  
  ref_3.student_id3 as c0, 
  case when ((ref_2.ttt |
-- 466798941
 ref_7.student_id) 
        and (ref_1.student_id2 is not NULL)) 
      and ((ref_3.student_id3 is NULL) 
        and (EXISTS (
          select  
              ref_8.student_id2 as c0, 
              ref_2.ttt as c1, 
              ref_8.student_id2 as c2, 
              ref_6.student_id as c3, 
              ref_2.student_id4 as c4, 
              (select xxxxxxxx from students3)
                 as c5, 
              ref_4.student_id4 as c6, 
              ref_3.student_id as c7
            from 
              students as ref_8
            where EXISTS (
              select  
                  subq_0.c5 as c0, 
                  57 as c1, 
                  ref_5.student_id3 as c2, 
                  ref_7.student_id2 as c3, 
                  ref_2.xxxxxxxx as c4
                from 
                  students3 as ref_9
                where ref_4.student_id4 is not NULL)))) then ref_1.student_id2 else ref_1.student_id2 end
     as c1, 
  ref_5.student_id2 as c2, 
  ref_5.student_id as c3, 
  case when (1=1) then ref_1.student_id3 else ref_1.student_id3 end
     as c4, 
  case when ref_6.student_id3 XOR
-- 603100422
 TRUNCATE
-- 1544875344
(
        subq_0.c1,
        ref_2.ttt) then ref_5.student_id3 else ref_5.student_id3 end
     as c5, 
  ref_7.student_id as c6, 
  ref_6.student_id2 as c7, 
  (select student_id3 from students)
     as c8, 
  ref_4.student_id4 as c9, 
  ref_1.student_id2 as c10
from 
  (select  
              ref_0.ttt as c0, 
              ref_0.xxxxxxxx as c1, 
              ref_0.student_id4 as c2, 
              ref_0.xxxxxxxx as c3, 
              (select xxxxxxxx from students3)
                 as c4, 
              ref_0.student_id4 as c5
            from 
              students3 as ref_0
            where ref_0.student_id4 is NULL) as subq_0
        inner join students as ref_1
              inner join students3 as ref_2
              on (ref_2.student_id4 XOR
-- 603100422
 ref_2.xxxxxxxx)
            right join students as ref_3
              left join students3 as ref_4
              on (ref_3.student_id2 = ref_4.student_id4 )
            on ((ref_3.student_id3 is not NULL) 
                or (ref_3.student_id3 is NULL))
          right join students as ref_5
          on (ref_2.xxxxxxxx MOD
-- 1894414408
 ref_2.xxxxxxxx)
        on ((1=1))
      right join students as ref_6
      on (ref_2.ttt XOR
-- 2088655144
 VALUES
-- 2001817668
(
            subq_0.c5))
    right join students as ref_7
    on (((ref_7.student_id2 ^
-- 391307067
 ref_6.student_id) 
          and (ref_7.student_id2 &
-- 166671026
 ref_7.student_id)) 
        or ((1<>1)))
where null MOD
-- 785548881
 ref_2.ttt