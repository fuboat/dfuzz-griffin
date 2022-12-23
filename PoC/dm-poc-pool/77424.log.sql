WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0
  from 
    (select  
          case when EXISTS (
              select  
                  ref_1.student_id as c0, 
                  ref_1.student_id as c1, 
                  ref_0.student_id as c2, 
                  ref_0.student_id as c3, 
                  ref_0.student_id2 as c4, 
                  ref_0.student_id2 as c5, 
                  ref_1.student_id2 as c6
                from 
                  students as ref_1
                where (ref_0.student_id2 LIKE
-- 461780768
 ref_1.student_id2) 
                  or (ref_0.student_id2 >=
-- 135177290
 ref_1.student_id2)) then ref_0.student_id2 else ref_0.student_id2 end
             as c0
        from 
          students as ref_0
        where ref_0.student_id2 =
-- 1486235104
 ref_0.student_id2) as subq_0
  where cast(coalesce(subq_0.c0,
      case when subq_0.c0 ==
-- 1628573790
 (select student_id2 from students)
             then subq_0.c0 else subq_0.c0 end
        ) as INT) !=
-- 71061648
 case when subq_0.c0 <>
-- 1206758863
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
      )
select  
    case when (ref_3.student_id is NULL) 
        and (subq_2.c0 LIKE
-- 461780768
 subq_1.c0) then ref_6.student_id2 else ref_6.student_id2 end
       as c0, 
    (select student_id from students)
       as c1, 
    ref_6.student_id2 as c2, 
    subq_2.c1 as c3, 
    subq_1.c2 as c4, 
    ref_4.student_id2 as c5
  from 
    (select  
            ref_2.student_id2 as c0, 
            ref_2.student_id as c1, 
            ref_2.student_id2 as c2, 
            16 as c3
          from 
            students as ref_2
          where ref_2.student_id2 <=
-- 45299067
 ref_2.student_id2) as subq_1
      inner join students as ref_3
              inner join students as ref_4
                left join students as ref_5
                on ((ref_5.student_id2 <>
-- 1206758863
 (select student_id2 from students)
                        ) 
                    and ((select student_id2 from students)
                         >
-- 912078408
 ref_4.student_id2))
              on ((1=1))
            inner join students as ref_6
            on (ref_5.student_id2 LIKE
-- 461780768
 ref_5.student_id2)
          inner join (select  
                48 as c0, 
                ref_7.student_id2 as c1, 
                ref_7.student_id2 as c2, 
                ref_7.student_id as c3, 
                ref_7.student_id2 as c4, 
                ref_7.student_id2 as c5, 
                ref_7.student_id2 as c6, 
                ref_7.student_id2 as c7, 
                ref_7.student_id2 as c8, 
                ref_7.student_id as c9, 
                ref_7.student_id as c10
              from 
                students as ref_7
              where ((1=1)) 
                and ((ref_7.student_id2 >
-- 912078408
 ref_7.student_id2) 
                  or ((1<>1)))) as subq_2
          on (subq_2.c5 <=
-- 45299067
 (select student_id2 from students)
                )
        inner join (select  
              ref_8.c0 as c0
            from 
              jennifer_0 as ref_8
            where (ref_8.c0 =
-- 1486235104
 ref_8.c0) 
              or (ref_8.c0 is NULL)) as subq_3
        on (subq_2.c2 >=
-- 135177290
 ref_6.student_id2)
      on (ref_4.student_id is NULL)
  where EXISTS (
    select  
        subq_1.c1 as c0, 
        ref_9.c0 as c1, 
        subq_1.c0 as c2, 
        subq_2.c4 as c3, 
        30 as c4, 
        ref_6.student_id as c5, 
        ref_9.c0 as c6, 
        ref_4.student_id2 as c7, 
        REVERSE
-- 1016499950
(
          cast(subq_2.c8 as INT)) as c8, 
        ref_9.c0 as c9, 
        subq_2.c5 as c10, 
        ref_3.student_id as c11, 
        ref_9.c0 as c12, 
        ref_4.student_id as c13, 
        subq_1.c3 as c14, 
        subq_1.c3 as c15, 
        ref_9.c0 as c16, 
        (select student_id from students)
           as c17, 
        ref_9.c0 as c18, 
        ref_3.student_id2 as c19, 
        ref_3.student_id as c20, 
        subq_3.c0 as c21
      from 
        jennifer_0 as ref_9
      where ref_6.student_id2 >=
-- 135177290
 cast(coalesce(ref_4.student_id2,
          subq_2.c4) as INT))
