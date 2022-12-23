WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0, 
    subq_0.c1 as c1, 
    case when (ref_1.student_id2 is not NULL) 
        and (ref_0.student_id <>
-- 2136363551
 ref_1.student_id) then ref_1.student_id else ref_1.student_id end
       as c2, 
    subq_0.c3 as c3, 
    17 as c4, 
    ref_1.student_id as c5, 
    ref_0.student_id2 as c6, 
    subq_0.c3 as c7, 
    ref_1.student_id as c8
  from 
    students as ref_0
      inner join students as ref_1
        left join (select  
              ref_2.student_id2 as c0, 
              ref_3.student_id as c1, 
              ref_3.student_id2 as c2, 
              ref_2.student_id as c3, 
              ref_2.student_id2 as c4
            from 
              students as ref_2
                left join students as ref_3
                on (ref_3.student_id2 LIKE
-- 529508606
 ref_2.student_id2)
            where ref_3.student_id >=
-- 2023159745
 ref_3.student_id) as subq_0
        on (subq_0.c3 LIKE
-- 1622595011
 subq_0.c3)
      on ((1<>1))
  where (((EXISTS (
          select  
              ref_1.student_id as c0, 
              ref_4.student_id2 as c1
            from 
              students as ref_4
            where ref_1.student_id is NULL)) 
        or ((subq_0.c1 !=
-- 317457580
 ref_1.student_id) 
          and (subq_0.c0 LIKE
-- 529508606
 ref_0.student_id2))) 
      or (ref_0.student_id <=
-- 1835913922
 ref_0.student_id)) 
    or (ref_1.student_id <=
-- 1835913922
 cast(null as DOUBLE))), 

jennifer_1 AS (select  
    53 as c0, 
    subq_1.c0 as c1, 
    subq_1.c0 as c2, 
    subq_1.c0 as c3, 
    subq_1.c0 as c4, 
    subq_1.c0 as c5, 
    subq_1.c0 as c6, 
    (select student_id from students)
       as c7
  from 
    (select  
          case when (((ref_5.student_id <=
-- 1835913922
 ref_5.student_id) 
                  and (ref_5.student_id is not NULL)) 
                and (EXISTS (
                  select  
                      ref_5.student_id2 as c0, 
                      ref_5.student_id as c1, 
                      ref_6.student_id as c2
                    from 
                      students as ref_6
                    where cast(null as DOUBLE) LIKE
-- 1967787158
 ref_5.student_id2))) 
              and (ref_5.student_id is not NULL) then ref_5.student_id else ref_5.student_id end
             as c0
        from 
          students as ref_5
        where EXISTS (
          select  
              ref_7.student_id as c0
            from 
              students as ref_7
            where (1=1))) as subq_1
  where subq_1.c0 >
-- 1123735140
 case when ((1=1)) 
        or (subq_1.c0 <>
-- 2136363551
 subq_1.c0) then subq_1.c0 else subq_1.c0 end
      )
select  
    subq_2.c0 as c0, 
    subq_3.c1 as c1, 
    subq_2.c0 as c2
  from 
    (select  
            ref_8.student_id2 as c0
          from 
            students as ref_8
          where ref_8.student_id2 LIKE
-- 529508606
 cast(null as TEXT)) as subq_2
      inner join (select  
            ref_9.student_id as c0, 
            ref_10.student_id as c1, 
            ref_11.c5 as c2, 
            ref_11.c0 as c3, 
            ref_10.student_id as c4, 
            ref_10.student_id2 as c5, 
            ref_9.student_id2 as c6, 
            ref_11.c2 as c7, 
            ref_10.student_id as c8, 
            ref_11.c4 as c9, 
            ref_11.c3 as c10, 
            ref_10.student_id as c11, 
            ref_11.c1 as c12, 
            ref_11.c2 as c13, 
            ref_10.student_id2 as c14
          from 
            students as ref_9
                right join students as ref_10
                on (ref_9.student_id >=
-- 2023159745
 ref_9.student_id)
              left join jennifer_1 as ref_11
              on (((1=1)) 
                  and ((ref_9.student_id2 LIKE
-- 529508606
 ref_10.student_id2) 
                    and (((ref_11.c7 <=
-- 1835913922
 ref_9.student_id) 
                        and ((1<>1))) 
                      and ((ref_11.c0 is not NULL) 
                        or (cast(null as DOUBLE) MOD
-- 353350916
 (select student_id from students)
                            )))))
          where ref_9.student_id is NULL) as subq_3
      on (subq_3.c11 >=
-- 2023159745
 subq_3.c13)
  where subq_3.c10 !=
-- 317457580
 subq_3.c11
