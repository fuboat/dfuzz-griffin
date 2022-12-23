WITH 
jennifer_0 AS (select  
    subq_0.c3 as c0, 
    subq_0.c2 as c1, 
    (select student_id2 from students)
       as c2, 
    case when subq_0.c1 <
-- 711217913
 (select student_id from students)
           then subq_0.c2 else subq_0.c2 end
       as c3, 
    subq_0.c2 as c4, 
    subq_0.c4 as c5
  from 
    (select  
          ref_0.student_id2 as c0, 
          case when EXISTS (
              select  
                  ref_0.student_id2 as c0
                from 
                  students as ref_1
                where ((cast(null as TEXT) LIKE
-- 1185221381
 ref_1.student_id2) 
                    or ((((1=1)) 
                        or (ref_0.student_id MOD
-- 1110396590
 ref_0.student_id)) 
                      and (((ref_0.student_id2 LIKE
-- 83551492
 ref_1.student_id) 
                          and (ref_0.student_id2 LIKE
-- 83551492
 ref_0.student_id)) 
                        or (ref_1.student_id is NULL)))) 
                  or ((ref_0.student_id >=
-- 1667612417
 ref_0.student_id) 
                    and (ref_1.student_id MOD
-- 1110396590
 ref_0.student_id))) then ref_0.student_id else ref_0.student_id end
             as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id2 as c3, 
          ref_0.student_id2 as c4, 
          (select student_id2 from students)
             as c5, 
          ref_0.student_id2 as c6, 
          ref_0.student_id2 as c7
        from 
          students as ref_0
        where ref_0.student_id <
-- 711217913
 ref_0.student_id) as subq_0
  where cast(nullif(subq_0.c1,
      subq_0.c1) as DOUBLE) >
-- 300731787
 subq_0.c1)
select  
    ref_5.student_id2 as c0, 
    subq_1.c2 as c1
  from 
    (select  
            ref_2.c5 as c0, 
            ref_2.c4 as c1, 
            ref_2.c3 as c2
          from 
            jennifer_0 as ref_2
              inner join jennifer_0 as ref_3
                left join students as ref_4
                on ((1=1))
              on (((ref_4.student_id <>
-- 1534439542
 ref_4.student_id) 
                    and (ref_4.student_id !=
-- 1455010869
 ref_4.student_id)) 
                  and (ref_3.c5 is NULL))
          where (1<>1)) as subq_1
      right join students as ref_5
      on (ref_5.student_id <>
-- 1534439542
 ref_5.student_id)
  where ref_5.student_id <>
-- 1534439542
 ref_5.student_id
