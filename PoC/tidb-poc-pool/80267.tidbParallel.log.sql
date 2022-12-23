select  
  nullif(ref_5.student_id2,
    ref_2.student_id3) as c0
from 
  students as ref_0
      inner join students3 as ref_1
            left join students as ref_2
            on (ref_1.ttt &&
-- 1927647495
 ref_1.xxxxxxxx)
          left join students as ref_3
            left join students as ref_4
              left join students as ref_5
              on ((1=1))
            on (null ^
-- 2005944460
 null)
          on (ref_4.student_id &
-- 456959710
 (select student_id from students)
                )
        left join (select  
              ref_6.student_id4 as c0, 
              ref_6.ttt as c1, 
              ref_6.ttt as c2, 
              ref_6.xxxxxxxx as c3
            from 
              students3 as ref_6
            where (select ttt from students3)
                 is NULL) as subq_0
        on (subq_0.c3 ||
-- 2099898397
 ref_2.student_id)
      on (subq_0.c1 is not NULL)
    right join (select  
          35 as c0, 
          ref_7.student_id3 as c1, 
          ref_7.student_id as c2
        from 
          students as ref_7
        where ((EXISTS (
              select  
                  ref_7.student_id2 as c0
                from 
                  students3 as ref_8
                where ref_7.student_id3 <
-- 157840563
 48)) 
            and (ref_7.student_id is not NULL)) 
          or (((1=1)) 
            or ((null &&
-- 674087531
 ref_7.student_id) 
              and ((((null XOR
-- 1043376243
 (select xxxxxxxx from students3)
                        ) 
                    and (ref_7.student_id /
-- 52165898
 null)) 
                  or ((EXISTS (
                      select  
                          ref_9.student_id4 as c0, 
                          ref_7.student_id3 as c1
                        from 
                          students3 as ref_9
                        where ref_9.xxxxxxxx &&
-- 373768766
 ref_9.xxxxxxxx)) 
                    or (ref_7.student_id3 is NULL))) 
                and ((1=1)))))) as subq_1
    on ((ref_0.student_id >=
-- 1579789124
 subq_0.c3) 
        or (VALUES
-- 1694978850
(
            ref_2.student_id) LIKE
-- 1543173172
 subq_0.c3))
where atan
-- 372519149
(
    ref_0.student_id,
    ref_1.xxxxxxxx) is not NULL