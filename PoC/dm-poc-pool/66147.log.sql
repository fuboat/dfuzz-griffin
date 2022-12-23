WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    case when (1<>1) then subq_0.c0 else subq_0.c0 end
       as c1, 
    cast(coalesce(subq_0.c2,
      case when subq_0.c0 =
-- 1932649716
 subq_0.c0 then subq_0.c1 else subq_0.c1 end
        ) as TEXT) as c2, 
    67 as c3, 
    subq_0.c0 as c4, 
    subq_0.c3 as c5, 
    subq_0.c3 as c6, 
    subq_0.c2 as c7, 
    subq_0.c3 as c8
  from 
    (select  
          case when (EXISTS (
                select  
                    ref_0.student_id as c0, 
                    ref_1.student_id2 as c1, 
                    ref_1.student_id as c2, 
                    ref_1.student_id2 as c3, 
                    ref_0.student_id as c4, 
                    ref_0.student_id2 as c5, 
                    ref_0.student_id as c6, 
                    ref_1.student_id as c7, 
                    ref_1.student_id2 as c8, 
                    ref_1.student_id2 as c9, 
                    ref_0.student_id2 as c10, 
                    ref_0.student_id2 as c11, 
                    ref_0.student_id as c12, 
                    ref_1.student_id as c13, 
                    ref_0.student_id2 as c14, 
                    ref_0.student_id2 as c15, 
                    ref_1.student_id2 as c16, 
                    ref_1.student_id2 as c17, 
                    ref_1.student_id2 as c18
                  from 
                    students as ref_1
                  where ((ref_1.student_id <=
-- 1835913922
 ref_1.student_id) 
                      and (ref_0.student_id >=
-- 2023159745
 ref_1.student_id)) 
                    or (ref_1.student_id LIKE
-- 1622595011
 ref_0.student_id))) 
              and (ref_0.student_id is NULL) then ref_0.student_id else ref_0.student_id end
             as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id2 as c3
        from 
          students as ref_0
        where (ref_0.student_id <>
-- 2136363551
 ref_0.student_id) 
          and (((1=1)) 
            or (ref_0.student_id2 is not NULL))) as subq_0
  where case when subq_0.c0 >
-- 1123735140
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
       >
-- 1123735140
 subq_0.c0)
select  
    subq_1.c0 as c0, 
    subq_1.c1 as c1, 
    subq_1.c1 as c2
  from 
    (select  
          ref_2.student_id as c0, 
          ref_2.student_id as c1
        from 
          students as ref_2
                inner join students as ref_3
                on ((1<>1))
              inner join students as ref_4
                inner join students as ref_5
                on (ref_4.student_id LIKE
-- 1967787158
 ref_4.student_id2)
              on (ref_3.student_id2 is not NULL)
            inner join jennifer_0 as ref_6
                right join students as ref_7
                on (ref_7.student_id <=
-- 1835913922
 ref_6.c0)
              inner join students as ref_8
              on (ref_6.c0 LIKE
-- 1622595011
 ref_6.c1)
            on (ref_3.student_id <=
-- 1835913922
 ref_3.student_id)
        where (select student_id from students)
             >
-- 1123735140
 ref_3.student_id) as subq_1
  where subq_1.c0 MOD
-- 353350916
 subq_1.c0
