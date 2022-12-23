select  
  subq_0.c1 as c0, 
  ISNUMERIC
-- 1787189168
(
    cast(cast(coalesce(subq_0.c0,
      case when subq_0.c1 !=
-- 464837581
 subq_0.c1 then subq_0.c0 else subq_0.c0 end
        ) as TEXT) as TEXT)) as c1, 
  subq_0.c0 as c2, 
  subq_0.c1 as c3, 
  subq_0.c0 as c4, 
  subq_0.c0 as c5, 
  cast(coalesce(subq_0.c0,
    subq_0.c0) as TEXT) as c6, 
  case when subq_0.c1 is NULL then subq_0.c1 else subq_0.c1 end
     as c7, 
  subq_0.c1 as c8, 
  case when ((1=1)) 
      and (EXISTS (
        select  
            subq_0.c1 as c0, 
            (select student_id2 from students)
               as c1, 
            ref_1.student_id2 as c2, 
            subq_0.c0 as c3, 
            subq_0.c1 as c4, 
            subq_0.c1 as c5, 
            subq_0.c0 as c6, 
            subq_0.c0 as c7, 
            subq_0.c0 as c8
          from 
            students as ref_1
          where ref_1.student_id2 LIKE
-- 110993018
 ref_1.student_id)) then subq_0.c1 else subq_0.c1 end
     as c9, 
  subq_0.c1 as c10
from 
  (select  
        ref_0.student_id2 as c0, 
        ref_0.student_id as c1
      from 
        students as ref_0
      where ref_0.student_id2 LIKE
-- 2131058752
 ref_0.student_id2) as subq_0
where case when EXISTS (
      select  
          ref_4.student_id2 as c0
        from 
          students as ref_2
                left join students as ref_3
                on ((1<>1))
              inner join students as ref_4
                inner join students as ref_5
                on (ref_5.student_id2 LIKE
-- 2131058752
 ref_4.student_id2)
              on (ref_5.student_id MOD
-- 493886463
 subq_0.c1)
            right join students as ref_6
            on (EXISTS (
                select  
                    ref_5.student_id as c0
                  from 
                    students as ref_7
                  where ref_2.student_id <
-- 700287639
 ref_7.student_id))
        where ((((ref_6.student_id >=
-- 707184680
 ref_4.student_id) 
                and ((ref_3.student_id ==
-- 1031207394
 ref_3.student_id) 
                  and ((ref_5.student_id2 is not NULL) 
                    or ((1<>1))))) 
              and (subq_0.c1 is not NULL)) 
            or ((select student_id2 from students)
                 is NULL)) 
          or ((select student_id2 from students)
               is not NULL)) then subq_0.c0 else subq_0.c0 end
     is NULL