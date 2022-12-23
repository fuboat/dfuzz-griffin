select  
  case when cast(null as DOUBLE) <=
-- 552620548
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
     as c0
from 
  (select  
        case when EXISTS (
            select  
                ref_2.student_id2 as c0, 
                ref_6.student_id2 as c1, 
                ref_1.student_id as c2, 
                99 as c3, 
                ref_4.student_id as c4, 
                ref_1.student_id2 as c5, 
                ref_4.student_id2 as c6, 
                ref_6.student_id as c7, 
                ref_4.student_id2 as c8, 
                ref_5.student_id as c9, 
                ref_5.student_id as c10, 
                ref_6.student_id as c11, 
                ref_1.student_id2 as c12, 
                ref_2.student_id as c13, 
                ref_2.student_id2 as c14, 
                ref_5.student_id as c15, 
                ref_2.student_id2 as c16, 
                ref_6.student_id as c17, 
                ref_2.student_id2 as c18, 
                ref_6.student_id as c19, 
                ref_1.student_id2 as c20, 
                ref_5.student_id2 as c21, 
                ref_5.student_id as c22, 
                ref_4.student_id2 as c23, 
                ref_1.student_id2 as c24, 
                ref_0.student_id as c25, 
                ref_2.student_id2 as c26, 
                ref_6.student_id as c27, 
                ref_3.student_id as c28, 
                ref_4.student_id2 as c29, 
                ref_6.student_id as c30, 
                ref_0.student_id2 as c31, 
                ref_2.student_id2 as c32, 
                ref_4.student_id2 as c33, 
                ref_6.student_id2 as c34, 
                (select student_id from students)
                   as c35, 
                ref_5.student_id as c36, 
                ref_6.student_id as c37, 
                ref_1.student_id2 as c38, 
                62 as c39, 
                ref_2.student_id2 as c40, 
                ref_6.student_id2 as c41, 
                ref_0.student_id as c42, 
                ref_2.student_id2 as c43, 
                ref_6.student_id2 as c44
              from 
                students as ref_5
                  right join students as ref_6
                  on ((ref_1.student_id >
-- 737071478
 ref_1.student_id) 
                      and (ref_5.student_id <=
-- 552620548
 ref_4.student_id))
              where (1<>1)) then cast(coalesce(ref_2.student_id,
            ref_3.student_id) as DOUBLE) else cast(coalesce(ref_2.student_id,
            ref_3.student_id) as DOUBLE) end
           as c0
      from 
        students as ref_0
            inner join students as ref_1
            on (ref_1.student_id2 is not NULL)
          left join students as ref_2
            inner join students as ref_3
              left join students as ref_4
              on (ref_3.student_id = ref_4.student_id )
            on (ref_3.student_id <
-- 796529518
 ref_2.student_id)
          on (ref_3.student_id ==
-- 1149306577
 ref_1.student_id)
      where (ref_2.student_id is NULL) 
        or ((1<>1))) as subq_0
where EXISTS (
  select  
      52 as c0, 
      subq_0.c0 as c1, 
      ref_7.student_id as c2, 
      ref_8.student_id2 as c3, 
      subq_0.c0 as c4, 
      case when ref_8.student_id >
-- 737071478
 subq_0.c0 then ref_7.student_id else ref_7.student_id end
         as c5, 
      subq_0.c0 as c6, 
      ref_7.student_id as c7, 
      REGEXP_INSTR
-- 255439570
(
        cast(ref_8.student_id as DOUBLE),
        cast(ref_8.student_id2 as TEXT)) as c8, 
      subq_0.c0 as c9, 
      ref_8.student_id2 as c10
    from 
      students as ref_7
        inner join students as ref_8
        on (ref_8.student_id2 LIKE
-- 889164757
 (select student_id2 from students)
              )
    where (1=1))