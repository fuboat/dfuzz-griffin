WITH 
jennifer_0 AS (select  
    subq_0.c3 as c0, 
    63 as c1, 
    (select student_id from students)
       as c2
  from 
    (select  
            ref_0.student_id as c0, 
            ref_0.student_id as c1, 
            ref_0.student_id as c2, 
            78 as c3
          from 
            students as ref_0
          where (ref_0.student_id <>
-- 2136363551
 ref_0.student_id) 
            or (ref_0.student_id !=
-- 317457580
 ref_0.student_id)) as subq_0
      inner join students as ref_1
      on ((((subq_0.c2 !=
-- 317457580
 subq_0.c0) 
              or (((1<>1)) 
                and (cast(null as DOUBLE) >=
-- 2023159745
 ref_1.student_id))) 
            and (ref_1.student_id =
-- 1932649716
 subq_0.c1)) 
          or ((subq_0.c2 LIKE
-- 1622595011
 subq_0.c0) 
            and (ref_1.student_id2 LIKE
-- 529508606
 ref_1.student_id2)))
  where (select student_id from students)
       >=
-- 2023159745
 subq_0.c1), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    cast(coalesce(subq_1.c0,
      subq_1.c0) as DOUBLE) as c1, 
    subq_1.c0 as c2, 
    subq_1.c0 as c3, 
    subq_1.c0 as c4, 
    84 as c5, 
    subq_1.c0 as c6, 
    subq_1.c0 as c7, 
    subq_1.c0 as c8, 
    subq_1.c0 as c9
  from 
    (select  
          case when (ref_2.student_id >=
-- 2023159745
 ref_2.student_id) 
              and (EXISTS (
                select  
                    ref_2.student_id as c0, 
                    ref_3.student_id2 as c1, 
                    ref_3.student_id2 as c2, 
                    ref_2.student_id2 as c3
                  from 
                    students as ref_3
                  where (ref_2.student_id =
-- 1932649716
 ref_3.student_id) 
                    or (EXISTS (
                      select  
                          ref_2.student_id2 as c0, 
                          ref_3.student_id as c1, 
                          ref_4.student_id as c2
                        from 
                          students as ref_4
                        where ref_2.student_id2 LIKE
-- 529508606
 ref_2.student_id2)))) then ref_2.student_id else ref_2.student_id end
             as c0
        from 
          students as ref_2
        where (ref_2.student_id ==
-- 606189876
 ref_2.student_id) 
          or ((ref_2.student_id2 LIKE
-- 529508606
 ref_2.student_id2) 
            and ((1=1)))) as subq_1
  where (EXISTS (
      select  
          subq_2.c4 as c0, 
          subq_1.c0 as c1, 
          subq_2.c0 as c2, 
          subq_2.c8 as c3, 
          subq_1.c0 as c4, 
          74 as c5, 
          subq_2.c0 as c6, 
          subq_2.c5 as c7
        from 
          (select  
                subq_1.c0 as c0, 
                subq_1.c0 as c1, 
                subq_1.c0 as c2, 
                subq_1.c0 as c3, 
                ref_5.student_id2 as c4, 
                ref_5.student_id as c5, 
                subq_1.c0 as c6, 
                ref_5.student_id2 as c7, 
                ref_5.student_id2 as c8
              from 
                students as ref_5
              where subq_1.c0 =
-- 1932649716
 subq_1.c0) as subq_2
        where subq_2.c5 is NULL)) 
    or (subq_1.c0 <=
-- 1835913922
 subq_1.c0))
select  
    ref_6.student_id as c0, 
    ref_6.student_id2 as c1, 
    subq_3.c0 as c2, 
    ref_6.student_id2 as c3, 
    subq_3.c0 as c4, 
    subq_3.c1 as c5, 
    ref_6.student_id as c6, 
    subq_3.c1 as c7, 
    subq_3.c1 as c8, 
    subq_3.c0 as c9, 
    (select student_id from students)
       as c10, 
    subq_3.c0 as c11, 
    subq_3.c1 as c12, 
    ref_6.student_id as c13
  from 
    students as ref_6
      inner join (select  
            62 as c0, 
            ref_8.c1 as c1
          from 
            jennifer_1 as ref_7
              right join jennifer_0 as ref_8
                  right join jennifer_1 as ref_9
                  on (ref_9.c7 !=
-- 317457580
 ref_9.c4)
                left join students as ref_10
                on (ref_8.c2 = ref_10.student_id )
              on (((((1<>1)) 
                      and (ref_9.c4 <=
-- 1835913922
 (select student_id from students)
                          )) 
                    and (ref_7.c8 >=
-- 2023159745
 ref_7.c9)) 
                  and (ref_7.c4 LIKE
-- 1967787158
 ref_10.student_id2))
          where ref_9.c6 >=
-- 2023159745
 ref_9.c0) as subq_3
      on (ref_6.student_id <=
-- 1835913922
 ref_6.student_id)
  where ref_6.student_id MOD
-- 353350916
 ref_6.student_id
