select  
  subq_1.c0 as c0, 
  subq_1.c0 as c1, 
  subq_0.c4 as c2, 
  ref_0.xxxxxxxx as c3, 
  case when COALESCE
-- 306773786
(
        ref_2.xxxxxxxx,
        ref_2.xxxxxxxx) *
-- 915136302
 ref_2.ttt then ref_1.student_id4 else ref_1.student_id4 end
     as c4, 
  (select student_id from students)
     as c5, 
  ref_0.student_id4 as c6
from 
  students3 as ref_0
      right join students3 as ref_1
        left join students3 as ref_2
          right join (select  
                ref_3.student_id as c0, 
                47 as c1, 
                ref_3.student_id2 as c2, 
                ref_4.student_id2 as c3, 
                ref_4.student_id as c4
              from 
                students as ref_3
                  inner join students as ref_4
                  on (ref_3.student_id3 = ref_4.student_id )
              where (select xxxxxxxx from students3)
                   |
-- 1367885820
 (select xxxxxxxx from students3)
                  ) as subq_0
          on (ref_2.student_id4 is NULL)
        on (ref_1.student_id4 = ref_2.student_id4 )
      on (ref_2.xxxxxxxx <>
-- 641900527
 ref_2.xxxxxxxx)
    left join (select  
            ref_5.student_id3 as c0
          from 
            students as ref_5
          where (ref_5.student_id >=
-- 1783703134
 ref_5.student_id) 
            or (69 *
-- 935704586
 null)) as subq_1
      inner join (select  
            ref_7.student_id2 as c0, 
            ref_7.student_id3 as c1, 
            ref_6.student_id2 as c2
          from 
            students as ref_6
              right join students as ref_7
              on (((EXISTS (
                      select  
                          ref_8.student_id as c0, 
                          ref_6.student_id as c1
                        from 
                          students as ref_8
                        where ref_8.student_id2 is NULL)) 
                    and (ref_6.student_id XOR
-- 2051004045
 (select ttt from students3)
                        )) 
                  and ((1=1)))
          where (ref_7.student_id3 is NULL) 
            or ((1=1))) as subq_2
      on ((null %
-- 1959664885
 null) 
          and ((select ttt from students3)
               OR
-- 87688391
 (select ttt from students3)
              ))
    on (subq_0.c0 is not NULL)
where VALUES
-- 446444433
(
    ref_0.ttt) MOD
-- 1364979800
 ref_2.xxxxxxxx