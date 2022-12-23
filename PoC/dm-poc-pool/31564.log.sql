select  
  case when subq_0.c1 =
-- 815859315
 subq_0.c1 then subq_0.c0 else subq_0.c0 end
     as c0, 
  subq_0.c1 as c1, 
  subq_0.c0 as c2
from 
  (select  
        ref_3.student_id2 as c0, 
        case when EXISTS (
            select  
                ref_6.student_id2 as c0, 
                ref_1.student_id as c1, 
                ref_1.student_id2 as c2, 
                ref_3.student_id2 as c3, 
                ref_3.student_id2 as c4
              from 
                students as ref_6
              where ((1<>1)) 
                and (((1<>1)) 
                  and ((ref_0.student_id <=
-- 460431190
 ref_2.student_id) 
                    or (ref_4.student_id2 LIKE
-- 2111866225
 ref_0.student_id2)))) then ref_4.student_id else ref_4.student_id end
           as c1
      from 
        students as ref_0
            right join students as ref_1
            on (ref_0.student_id = ref_1.student_id )
          left join students as ref_2
            left join students as ref_3
              right join students as ref_4
              on (ref_4.student_id !=
-- 652055793
 ref_3.student_id)
            on (EXISTS (
                select  
                    ref_3.student_id2 as c0, 
                    ref_3.student_id as c1, 
                    ref_2.student_id2 as c2, 
                    ref_4.student_id as c3, 
                    ref_2.student_id as c4
                  from 
                    students as ref_5
                  where (1<>1)))
          on ((1=1))
      where ref_1.student_id2 is NULL) as subq_0
where EXISTS (
  select  
      case when ref_7.student_id2 is NULL then ref_8.student_id else ref_8.student_id end
         as c0, 
      ref_10.student_id2 as c1, 
      18 as c2
    from 
      students as ref_7
              inner join students as ref_8
              on (((ref_7.student_id2 LIKE
-- 2111866225
 cast(null as TEXT)) 
                    or (ref_7.student_id <>
-- 142611409
 ref_7.student_id)) 
                  and ((ref_8.student_id2 LIKE
-- 111343390
 ref_8.student_id) 
                    or ((select student_id2 from students)
                         LIKE
-- 2111866225
 cast(null as TEXT))))
            inner join students as ref_9
            on (ref_8.student_id = ref_9.student_id )
          inner join students as ref_10
          on (subq_0.c0 LIKE
-- 111343390
 subq_0.c1)
        left join students as ref_11
        on (ref_9.student_id = ref_11.student_id )
    where ref_11.student_id ==
-- 1669165879
 subq_0.c1)