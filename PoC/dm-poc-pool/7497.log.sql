WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    subq_0.c0 as c1
  from 
    (select  
          ref_2.student_id as c0, 
          case when EXISTS (
              select  
                  ref_3.student_id2 as c0
                from 
                  students as ref_4
                where EXISTS (
                  select  
                      ref_4.student_id2 as c0, 
                      ref_2.student_id as c1, 
                      ref_2.student_id2 as c2, 
                      ref_2.student_id as c3, 
                      ref_5.student_id as c4, 
                      ref_4.student_id2 as c5, 
                      ref_3.student_id as c6, 
                      ref_4.student_id as c7, 
                      ref_0.student_id as c8, 
                      ref_2.student_id as c9, 
                      ref_2.student_id2 as c10, 
                      ref_1.student_id2 as c11, 
                      ref_4.student_id2 as c12, 
                      ref_0.student_id as c13, 
                      ref_1.student_id as c14
                    from 
                      students as ref_5
                    where ref_3.student_id LIKE
-- 1159009628
 ref_2.student_id)) then ref_1.student_id else ref_1.student_id end
             as c1
        from 
          students as ref_0
                inner join students as ref_1
                on ((1=1))
              right join students as ref_2
              on (ref_0.student_id =
-- 1211687684
 (select student_id from students)
                    )
            inner join students as ref_3
            on ((ref_2.student_id MOD
-- 1544928980
 ref_0.student_id) 
                or (ref_1.student_id <>
-- 1129643180
 ref_0.student_id))
        where (ref_2.student_id ==
-- 589494289
 ref_3.student_id) 
          or (ref_2.student_id >
-- 1568713979
 (select student_id from students)
              )) as subq_0
  where cast(coalesce(case when subq_0.c1 MOD
-- 1544928980
 subq_0.c1 then (select student_id2 from students)
           else (select student_id2 from students)
           end
        ,
      (select student_id2 from students)
        ) as TEXT) LIKE
-- 629116052
 case when subq_0.c0 LIKE
-- 1159009628
 subq_0.c1 then cast(null as TEXT) else cast(null as TEXT) end
      ), 

jennifer_1 AS (select  
    ref_6.student_id2 as c0
  from 
    students as ref_6
  where REPEAT
-- 131211119
(
      cast(ref_6.student_id2 as TEXT),
      cast(ref_6.student_id as DOUBLE)) is not NULL)
select  
    subq_1.c0 as c0, 
    subq_1.c0 as c1
  from 
    (select  
          ref_7.c0 as c0
        from 
          jennifer_0 as ref_7
            right join jennifer_0 as ref_8
            on (ref_7.c1 = ref_8.c0 )
        where ref_8.c0 <
-- 802333329
 ref_8.c1) as subq_1
  where (subq_1.c0 <>
-- 1129643180
 subq_1.c0) 
    or (((((1<>1)) 
          and (subq_1.c0 LIKE
-- 950361526
 cast(null as TEXT))) 
        or (cast(null as TEXT) LIKE
-- 629116052
 cast(null as TEXT))) 
      or (subq_1.c0 ==
-- 589494289
 (select student_id from students)
          ))
