select  
  ref_5.student_id2 as c0, 
  ref_5.student_id as c1
from 
  (select  
              ref_0.student_id as c0
            from 
              students as ref_0
                right join students as ref_1
                on ((ref_0.student_id !=
-- 1051332773
 ref_1.student_id) 
                    or (ref_0.student_id LIKE
-- 510507173
 ref_0.student_id2))
            where ((1=1)) 
              and ((1=1))) as subq_0
        left join students as ref_2
            left join students as ref_3
            on (((ref_3.student_id2 is NULL) 
                  or (ref_3.student_id2 LIKE
-- 498709779
 ref_2.student_id)) 
                or (ref_2.student_id LIKE
-- 2117690129
 cast(null as DOUBLE)))
          inner join students as ref_4
          on (ref_3.student_id <=
-- 1319254618
 cast(null as DOUBLE))
        on ((1=1))
      left join students as ref_5
      on (ref_4.student_id >
-- 2142925632
 ref_5.student_id)
    left join (select  
          ref_6.student_id as c0, 
          ref_6.student_id2 as c1, 
          ref_6.student_id2 as c2
        from 
          students as ref_6
        where ref_6.student_id =
-- 1933305580
 ref_6.student_id) as subq_1
    on (cast(null as DOUBLE) <=
-- 1319254618
 ref_2.student_id)
where (((select student_id2 from students)
         is NULL) 
    or ((select student_id2 from students)
         is not NULL)) 
  or ((select student_id from students)
       <=
-- 1319254618
 ref_4.student_id)