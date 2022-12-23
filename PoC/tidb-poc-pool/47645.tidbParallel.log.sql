select  
  subq_0.c7 as c0, 
  subq_0.c10 as c1, 
  coalesce(subq_0.c1,
    27) as c2, 
  subq_0.c7 as c3, 
  subq_0.c1 as c4, 
  (select xxxxxxxx from students3)
     as c5, 
  subq_0.c9 as c6, 
  (select student_id from students)
     as c7
from 
  (select  
        ref_4.student_id3 as c0, 
        ref_2.student_id2 as c1, 
        ref_2.student_id as c2, 
        ref_3.student_id4 as c3, 
        81 as c4, 
        coalesce(ref_2.student_id2,
          ref_4.student_id) as c5, 
        ref_1.student_id2 as c6, 
        (select ttt from students3)
           as c7, 
        ref_1.student_id2 as c8, 
        ref_5.student_id3 as c9, 
        ref_1.student_id3 as c10, 
        ref_0.student_id4 as c11, 
        24 as c12
      from 
        students3 as ref_0
              inner join students as ref_1
              on (98 is not NULL)
            inner join students as ref_2
            on (ref_1.student_id3 = ref_2.student_id )
          right join students3 as ref_3
              inner join students as ref_4
              on (ref_4.student_id <=
-- 1977648522
 ref_3.ttt)
            left join students as ref_5
              inner join students as ref_6
              on (ref_5.student_id AND
-- 496060028
 (select xxxxxxxx from students3)
                    )
            on ((select student_id2 from students)
                   is NULL)
          on (ref_4.student_id MOD
-- 1175526309
 ref_0.ttt)
      where ref_4.student_id3 |
-- 435889744
 ref_0.xxxxxxxx) as subq_0
where VALUES
-- 103827878
(
    subq_0.c7) =
-- 1070575321
 case when subq_0.c5 =
-- 555996658
 (select xxxxxxxx from students3)
         then 53 else 53 end
    