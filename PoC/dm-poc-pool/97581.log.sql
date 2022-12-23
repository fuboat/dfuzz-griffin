WITH 
jennifer_0 AS (select  
    subq_1.c10 as c0
  from 
    (select  
          18 as c0, 
          subq_0.c0 as c1, 
          subq_0.c3 as c2, 
          subq_0.c1 as c3, 
          subq_0.c5 as c4, 
          (select student_id2 from students)
             as c5, 
          subq_0.c1 as c6, 
          subq_0.c4 as c7, 
          case when EXISTS (
              select  
                  ref_1.student_id as c0
                from 
                  students as ref_1
                where ((subq_0.c1 LIKE
-- 983262489
 subq_0.c5) 
                    or (subq_0.c5 ==
-- 1453801203
 subq_0.c3)) 
                  or (EXISTS (
                    select  
                        35 as c0, 
                        subq_0.c5 as c1, 
                        ref_2.student_id as c2, 
                        (select student_id2 from students)
                           as c3, 
                        subq_0.c2 as c4, 
                        subq_0.c3 as c5, 
                        subq_0.c3 as c6, 
                        ref_1.student_id2 as c7, 
                        subq_0.c8 as c8, 
                        subq_0.c6 as c9, 
                        ref_2.student_id as c10, 
                        ref_1.student_id as c11, 
                        ref_2.student_id2 as c12
                      from 
                        students as ref_2
                      where (1=1)))) then subq_0.c3 else subq_0.c3 end
             as c8, 
          subq_0.c9 as c9, 
          subq_0.c5 as c10, 
          subq_0.c4 as c11, 
          subq_0.c5 as c12
        from 
          (select  
                ref_0.student_id2 as c0, 
                ref_0.student_id2 as c1, 
                ref_0.student_id as c2, 
                ref_0.student_id as c3, 
                31 as c4, 
                ref_0.student_id as c5, 
                (select student_id2 from students)
                   as c6, 
                ref_0.student_id2 as c7, 
                ref_0.student_id2 as c8, 
                ref_0.student_id2 as c9
              from 
                students as ref_0
              where ref_0.student_id2 is NULL) as subq_0
        where (((subq_0.c2 =
-- 1191428862
 (select student_id from students)
                  ) 
              and ((cast(null as DOUBLE) ==
-- 1453801203
 subq_0.c2) 
                and (subq_0.c3 >=
-- 1016685695
 subq_0.c2))) 
            and (((((subq_0.c0 is not NULL) 
                    or (subq_0.c2 >
-- 133319862
 subq_0.c5)) 
                  and ((1<>1))) 
                or (subq_0.c5 ==
-- 1453801203
 subq_0.c5)) 
              and (subq_0.c4 is NULL))) 
          or ((select student_id from students)
               is not NULL)) as subq_1
  where ((subq_1.c8 <=
-- 1552858089
 subq_1.c10) 
      and ((subq_1.c2 =
-- 1191428862
 subq_1.c4) 
        or (EXISTS (
          select  
              ref_3.student_id2 as c0, 
              subq_1.c9 as c1, 
              subq_1.c8 as c2
            from 
              students as ref_3
            where subq_1.c10 =
-- 1191428862
 (select student_id from students)
                )))) 
    or (subq_1.c9 LIKE
-- 983262489
 subq_1.c8)), 

jennifer_1 AS (select  
    subq_3.c0 as c0, 
    subq_3.c3 as c1, 
    subq_2.c0 as c2, 
    subq_3.c4 as c3, 
    subq_3.c6 as c4, 
    subq_2.c1 as c5, 
    case when 26 is NULL then cast(coalesce(subq_2.c1,
        subq_2.c1) as INT) else cast(coalesce(subq_2.c1,
        subq_2.c1) as INT) end
       as c6, 
    subq_3.c4 as c7, 
    subq_3.c4 as c8
  from 
    (select  
            ref_4.student_id2 as c0, 
            81 as c1
          from 
            students as ref_4
          where ref_4.student_id <
-- 962672025
 ref_4.student_id) as subq_2
      inner join (select  
            ref_5.student_id as c0, 
            ref_5.student_id2 as c1, 
            ref_5.student_id2 as c2, 
            ref_5.student_id as c3, 
            ref_5.student_id2 as c4, 
            ref_5.student_id2 as c5, 
            ref_5.student_id2 as c6
          from 
            students as ref_5
          where ref_5.student_id is not NULL) as subq_3
      on ((1<>1))
  where (subq_3.c3 !=
-- 1042137798
 subq_3.c0) 
    and (subq_3.c0 LIKE
-- 1694539746
 subq_3.c0)), 

jennifer_2 AS (select  
    subq_4.c0 as c0, 
    subq_4.c1 as c1, 
    subq_4.c1 as c2
  from 
    (select  
          ref_7.student_id2 as c0, 
          cast(coalesce(ref_8.student_id,
            ref_7.student_id) as DOUBLE) as c1
        from 
          students as ref_6
              right join students as ref_7
              on (ref_6.student_id = ref_7.student_id )
            left join students as ref_8
            on (ref_7.student_id MOD
-- 1596390851
 ref_8.student_id)
        where ref_6.student_id <=
-- 1552858089
 ref_8.student_id) as subq_4
  where subq_4.c1 ==
-- 1453801203
 subq_4.c1), 

jennifer_3 AS (select  
    subq_5.c2 as c0, 
    subq_5.c1 as c1, 
    subq_5.c0 as c2, 
    subq_5.c0 as c3, 
    BIT_LENGTH
-- 1789545183
(
      cast(subq_5.c0 as TEXT)) as c4, 
    subq_5.c0 as c5, 
    subq_5.c2 as c6, 
    cast(coalesce(subq_5.c1,
      subq_5.c0) as TEXT) as c7, 
    subq_5.c2 as c8, 
    37 as c9, 
    subq_5.c0 as c10, 
    subq_5.c2 as c11, 
    subq_5.c0 as c12
  from 
    (select  
          ref_9.student_id2 as c0, 
          ref_9.student_id2 as c1, 
          ref_9.student_id as c2
        from 
          students as ref_9
        where ref_9.student_id2 LIKE
-- 983262489
 cast(null as DOUBLE)) as subq_5
  where subq_5.c2 <>
-- 1831172301
 subq_5.c2)
select  
    ref_10.c0 as c0, 
    ref_10.c0 as c1
  from 
    jennifer_0 as ref_10
      left join (select  
            ref_11.c0 as c0, 
            ref_11.c0 as c1
          from 
            jennifer_0 as ref_11
          where ref_11.c0 ==
-- 1453801203
 ref_11.c0) as subq_6
      on (subq_6.c1 >=
-- 1016685695
 subq_6.c1)
  where case when ref_10.c0 MOD
-- 1596390851
 subq_6.c0 then ref_10.c0 else ref_10.c0 end
       >
-- 133319862
 case when (select student_id2 from students)
           LIKE
-- 926987596
 (select student_id2 from students)
           then ref_10.c0 else ref_10.c0 end
      
