WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0, 
    subq_0.c1 as c1, 
    (select student_id from students)
       as c2, 
    subq_0.c2 as c3, 
    case when (1=1) then subq_0.c1 else subq_0.c1 end
       as c4
  from 
    (select  
          case when ref_0.student_id =
-- 1676382650
 ref_1.student_id then ref_1.student_id else ref_1.student_id end
             as c0, 
          ref_0.student_id2 as c1, 
          8 as c2
        from 
          students as ref_0
            inner join students as ref_1
            on ((((EXISTS (
                      select  
                          ref_2.student_id2 as c0, 
                          ref_2.student_id as c1
                        from 
                          students as ref_2
                        where ref_0.student_id <
-- 695627551
 ref_2.student_id)) 
                    and ((1<>1))) 
                  and (cast(null as TEXT) LIKE
-- 1848239428
 cast(null as DOUBLE))) 
                and (ref_1.student_id ==
-- 1575003658
 ref_0.student_id))
        where ref_1.student_id is not NULL) as subq_0
  where subq_0.c0 ==
-- 1575003658
 subq_0.c0), 

jennifer_1 AS (select  
    12 as c0, 
    subq_1.c4 as c1, 
    case when (subq_1.c4 LIKE
-- 1848239428
 case when EXISTS (
              select  
                  subq_1.c0 as c0, 
                  subq_1.c4 as c1, 
                  subq_1.c4 as c2, 
                  subq_1.c4 as c3, 
                  ref_5.student_id2 as c4, 
                  ref_5.student_id as c5, 
                  ref_5.student_id2 as c6, 
                  ref_5.student_id2 as c7, 
                  ref_5.student_id2 as c8, 
                  subq_1.c4 as c9, 
                  39 as c10, 
                  subq_1.c0 as c11
                from 
                  students as ref_5
                where (subq_1.c1 ==
-- 1575003658
 subq_1.c2) 
                  and ((select student_id2 from students)
                       LIKE
-- 1848239428
 subq_1.c2)) then subq_1.c1 else subq_1.c1 end
            ) 
        and (40 is NULL) then subq_1.c2 else subq_1.c2 end
       as c2, 
    subq_1.c2 as c3, 
    subq_1.c1 as c4, 
    subq_1.c0 as c5, 
    subq_1.c0 as c6, 
    subq_1.c2 as c7, 
    subq_1.c1 as c8
  from 
    (select  
          ref_3.student_id2 as c0, 
          ref_3.student_id as c1, 
          case when EXISTS (
              select  
                  ref_4.student_id2 as c0, 
                  ref_3.student_id2 as c1, 
                  ref_4.student_id as c2, 
                  ref_4.student_id2 as c3, 
                  ref_4.student_id2 as c4
                from 
                  students as ref_4
                where ((ref_4.student_id2 is NULL) 
                    or (ref_4.student_id LIKE
-- 318513885
 ref_3.student_id2)) 
                  and ((select student_id2 from students)
                       LIKE
-- 1679230692
 ref_4.student_id2)) then ref_3.student_id else ref_3.student_id end
             as c2, 
          ref_3.student_id as c3, 
          ref_3.student_id2 as c4
        from 
          students as ref_3
        where ((1<>1)) 
          and ((select student_id from students)
               <
-- 695627551
 ref_3.student_id)) as subq_1
  where cast(nullif(case when subq_1.c1 >
-- 143825790
 subq_1.c1 then subq_1.c2 else subq_1.c2 end
        ,
      subq_1.c1) as DOUBLE) <=
-- 1208507882
 (select student_id from students)
      ), 

jennifer_2 AS (select  
    ref_6.student_id as c0, 
    ref_7.student_id as c1, 
    ref_7.student_id as c2, 
    ref_8.student_id as c3, 
    ref_7.student_id2 as c4, 
    ref_8.student_id2 as c5, 
    (select student_id from students)
       as c6, 
    cast(coalesce(ref_7.student_id2,
      ref_8.student_id2) as TEXT) as c7
  from 
    students as ref_6
        left join students as ref_7
        on (ref_7.student_id >=
-- 591389225
 ref_6.student_id)
      right join students as ref_8
      on ((ref_8.student_id <>
-- 657258062
 ref_6.student_id) 
          or (ref_6.student_id LIKE
-- 870225144
 ref_8.student_id))
  where (ref_6.student_id MOD
-- 716510225
 cast(null as DOUBLE)) 
    and (ref_6.student_id2 LIKE
-- 1679230692
 ref_6.student_id2))
select  
    case when (((1=1)) 
          and (((EXISTS (
                select  
                    subq_2.c0 as c0
                  from 
                    jennifer_1 as ref_11
                  where (subq_2.c0 is not NULL) 
                    and ((ref_11.c4 >
-- 143825790
 ref_11.c7) 
                      or (ref_11.c4 >=
-- 591389225
 ref_11.c2)))) 
              or ((1=1))) 
            and ((subq_2.c0 =
-- 1676382650
 subq_2.c0) 
              and (subq_2.c0 LIKE
-- 318513885
 cast(null as TEXT))))) 
        or ((subq_2.c0 is not NULL) 
          and (subq_2.c0 is NULL)) then subq_2.c0 else subq_2.c0 end
       as c0
  from 
    (select  
          ref_9.student_id as c0
        from 
          students as ref_9
            inner join jennifer_2 as ref_10
            on (ref_9.student_id2 LIKE
-- 1679230692
 (select student_id2 from students)
                  )
        where cast(null as TEXT) LIKE
-- 1848239428
 ref_9.student_id) as subq_2
  where (case when subq_2.c0 <=
-- 1208507882
 (select student_id from students)
             then cast(nullif(subq_2.c0,
          subq_2.c0) as DOUBLE) else cast(nullif(subq_2.c0,
          subq_2.c0) as DOUBLE) end
         MOD
-- 716510225
 cast(null as DOUBLE)) 
    and (cast(nullif(subq_2.c0,
        subq_2.c0) as DOUBLE) is NULL)
