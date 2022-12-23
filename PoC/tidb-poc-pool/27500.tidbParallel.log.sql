select  
  ref_6.student_id2 as c0, 
  subq_0.c0 as c1
from 
  (select  
            ref_2.xxxxxxxx as c0, 
            ref_0.student_id4 as c1, 
            ref_2.ttt as c2
          from 
            students3 as ref_0
              inner join students as ref_1
                left join students3 as ref_2
                on ((EXISTS (
                      select  
                          ref_2.student_id4 as c0, 
                          ref_1.student_id3 as c1
                        from 
                          students3 as ref_3
                        where EXISTS (
                          select  
                              ref_3.ttt as c0, 
                              ref_3.xxxxxxxx as c1
                            from 
                              students3 as ref_4
                            where (1=1)))) 
                    or (ref_2.student_id4 |
-- 1178863856
 ref_2.ttt))
              on (ref_1.student_id2 is NULL)
          where ((EXISTS (
                select  
                    ref_0.student_id4 as c0
                  from 
                    students as ref_5
                  where (ref_1.student_id2 <>
-- 1364109890
 ref_0.ttt) 
                    and (ref_2.ttt >=
-- 409003719
 ref_0.xxxxxxxx))) 
              and (ref_0.xxxxxxxx &
-- 232777707
 ref_1.student_id)) 
            or (ref_0.ttt /
-- 110293630
 ref_2.xxxxxxxx)) as subq_0
      right join students as ref_6
      on ((ref_6.student_id &&
-- 69681938
 (select xxxxxxxx from students3)
              ) 
          or ((1=1)))
    right join students as ref_7
    on ((((subq_0.c2 &
-- 315489908
 ref_6.student_id2) 
            and (ref_7.student_id is not NULL)) 
          and (subq_0.c2 *
-- 2009073821
 ref_7.student_id)) 
        and (ref_7.student_id2 <>
-- 1364109890
 subq_0.c2))
where VALUES
-- 1721809036
(
    subq_0.c1) <=
-- 1846671947
 case when subq_0.c0 |
-- 2057713583
 subq_0.c0 then ref_7.student_id2 else ref_7.student_id2 end
    