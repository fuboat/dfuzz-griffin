select  
  subq_0.c4 as c0, 
  case when subq_0.c4 <=
-- 939998119
 subq_0.c4 then subq_0.c0 else subq_0.c0 end
     as c1, 
  (select student_id2 from students)
     as c2, 
  subq_0.c5 as c3, 
  case when subq_0.c3 is NULL then subq_0.c6 else subq_0.c6 end
     as c4, 
  subq_0.c5 as c5, 
  subq_0.c2 as c6, 
  subq_0.c6 as c7, 
  case when subq_0.c2 =
-- 1020981889
 subq_0.c2 then subq_0.c6 else subq_0.c6 end
     as c8
from 
  (select  
        ref_2.student_id2 as c0, 
        ref_3.student_id2 as c1, 
        ref_5.student_id as c2, 
        ref_3.student_id as c3, 
        ref_2.student_id as c4, 
        cast(coalesce(ref_7.student_id2,
          ref_2.student_id2) as TEXT) as c5, 
        ref_7.student_id2 as c6, 
        case when EXISTS (
            select  
                ref_3.student_id2 as c0, 
                ref_4.student_id2 as c1
              from 
                students as ref_8
                  inner join students as ref_9
                  on (((EXISTS (
                          select  
                              ref_6.student_id as c0, 
                              ref_2.student_id2 as c1, 
                              ref_7.student_id2 as c2
                            from 
                              students as ref_10
                            where EXISTS (
                              select  
                                  ref_4.student_id as c0, 
                                  ref_11.student_id as c1, 
                                  ref_1.student_id as c2, 
                                  ref_8.student_id as c3, 
                                  ref_4.student_id as c4
                                from 
                                  students as ref_11
                                where (1<>1)))) 
                        or ((1=1))) 
                      or ((ref_1.student_id <=
-- 939998119
 ref_3.student_id) 
                        and (ref_8.student_id MOD
-- 1768956932
 ref_6.student_id)))
              where ref_5.student_id >=
-- 1746623578
 ref_0.student_id) then ref_7.student_id2 else ref_7.student_id2 end
           as c7
      from 
        students as ref_0
          left join students as ref_1
                right join students as ref_2
                on (ref_1.student_id = ref_2.student_id )
              left join students as ref_3
                  inner join students as ref_4
                  on (ref_4.student_id MOD
-- 1768956932
 ref_4.student_id)
                inner join students as ref_5
                on ((ref_5.student_id <>
-- 75263240
 ref_3.student_id) 
                    or (ref_4.student_id =
-- 1020981889
 ref_4.student_id))
              on (ref_5.student_id LIKE
-- 753151054
 ref_4.student_id2)
            left join students as ref_6
              right join students as ref_7
              on ((ref_6.student_id >
-- 80147293
 ref_7.student_id) 
                  or ((1<>1)))
            on (ref_7.student_id <>
-- 75263240
 ref_5.student_id)
          on (ref_4.student_id <=
-- 939998119
 ref_5.student_id)
      where ref_2.student_id >
-- 80147293
 ref_5.student_id) as subq_0
where EXISTS (
  select  
      subq_0.c7 as c0, 
      ref_13.student_id as c1, 
      subq_1.c2 as c2, 
      ref_13.student_id2 as c3, 
      subq_0.c3 as c4, 
      82 as c5, 
      subq_0.c0 as c6, 
      REGEXP_SUBSTR
-- 779043527
(
        cast(cast(nullif(ref_13.student_id,
          subq_0.c4) as DOUBLE) as DOUBLE),
        cast(ref_13.student_id as DOUBLE)) as c7
    from 
      (select  
              ref_12.student_id2 as c0, 
              subq_0.c3 as c1, 
              subq_0.c6 as c2, 
              subq_0.c1 as c3
            from 
              students as ref_12
            where ref_12.student_id LIKE
-- 886256344
 ref_12.student_id) as subq_1
        left join students as ref_13
        on (subq_0.c3 LIKE
-- 886256344
 subq_1.c1)
    where EXISTS (
      select  
          subq_0.c7 as c0, 
          subq_0.c6 as c1, 
          subq_0.c2 as c2, 
          subq_1.c0 as c3, 
          subq_0.c5 as c4, 
          ref_13.student_id as c5, 
          ref_14.student_id2 as c6, 
          ref_13.student_id2 as c7, 
          subq_0.c0 as c8, 
          ref_13.student_id2 as c9, 
          subq_1.c1 as c10, 
          ref_14.student_id2 as c11, 
          subq_1.c0 as c12, 
          subq_1.c0 as c13, 
          ref_14.student_id as c14, 
          cast(coalesce(ref_13.student_id2,
            subq_0.c0) as TEXT) as c15
        from 
          students as ref_14
        where subq_1.c1 >
-- 80147293
 subq_0.c2))