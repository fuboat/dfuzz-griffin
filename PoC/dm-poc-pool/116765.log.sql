WITH 
jennifer_0 AS (select  
    subq_0.c1 as c0, 
    subq_0.c1 as c1, 
    subq_0.c0 as c2, 
    cast(nullif(subq_0.c0,
      subq_0.c1) as DOUBLE) as c3, 
    subq_0.c0 as c4, 
    REPLICATE
-- 1610670806
(
      cast(subq_0.c1 as DOUBLE),
      cast(subq_0.c0 as DOUBLE)) as c5, 
    subq_0.c0 as c6
  from 
    (select  
          ref_0.student_id as c0, 
          ref_1.student_id as c1
        from 
          students as ref_0
            right join students as ref_1
            on (ref_0.student_id >=
-- 1304352949
 (select student_id from students)
                  )
        where (select student_id from students)
             >=
-- 1304352949
 ref_1.student_id) as subq_0
  where (subq_0.c1 ==
-- 1194559277
 case when (subq_0.c0 LIKE
-- 13146790
 subq_0.c0) 
          or (((subq_0.c0 is not NULL) 
              or (subq_0.c1 >
-- 714481123
 subq_0.c1)) 
            or (subq_0.c0 =
-- 1235238502
 subq_0.c1)) then subq_0.c1 else subq_0.c1 end
        ) 
    or (subq_0.c0 is not NULL)), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    subq_1.c2 as c1, 
    subq_1.c0 as c2, 
    subq_1.c2 as c3
  from 
    (select  
          ref_2.student_id as c0, 
          case when (ref_3.student_id !=
-- 727843428
 (select student_id from students)
                  ) 
              and ((((cast(null as DOUBLE) >
-- 714481123
 ref_3.student_id) 
                    or (ref_3.student_id >=
-- 1304352949
 ref_4.student_id)) 
                  and (EXISTS (
                    select  
                        ref_2.student_id as c0, 
                        ref_2.student_id as c1, 
                        ref_6.student_id as c2
                      from 
                        students as ref_6
                      where (ref_2.student_id >=
-- 1304352949
 ref_6.student_id) 
                        or ((ref_2.student_id is not NULL) 
                          and (ref_3.student_id LIKE
-- 13146790
 ref_4.student_id))))) 
                and (((ref_4.student_id is NULL) 
                    or (ref_3.student_id <
-- 1277511625
 ref_2.student_id)) 
                  and (((1=1)) 
                    or (ref_2.student_id is not NULL)))) then (select student_id from students)
               else (select student_id from students)
               end
             as c1, 
          ref_3.student_id as c2
        from 
          students as ref_2
            left join students as ref_3
              inner join students as ref_4
                right join students as ref_5
                on (ref_4.student_id is NULL)
              on (ref_5.student_id is not NULL)
            on (ref_4.student_id <=
-- 2112043682
 ref_4.student_id)
        where ref_3.student_id MOD
-- 107230151
 ref_3.student_id) as subq_1
  where EXISTS (
    select  
        subq_1.c2 as c0, 
        subq_1.c1 as c1, 
        subq_1.c2 as c2, 
        subq_1.c1 as c3, 
        subq_2.c0 as c4, 
        subq_1.c0 as c5, 
        93 as c6, 
        case when subq_1.c2 <
-- 1277511625
 subq_1.c0 then (select student_id from students)
             else (select student_id from students)
             end
           as c7, 
        subq_1.c1 as c8, 
        subq_1.c1 as c9, 
        subq_1.c0 as c10, 
        subq_1.c1 as c11, 
        subq_2.c0 as c12, 
        subq_2.c0 as c13, 
        subq_2.c0 as c14
      from 
        (select  
              ref_7.student_id as c0
            from 
              students as ref_7
            where EXISTS (
              select  
                  subq_1.c2 as c0, 
                  subq_1.c2 as c1, 
                  subq_1.c1 as c2, 
                  ref_8.student_id as c3
                from 
                  students as ref_8
                where subq_1.c1 <>
-- 423401433
 subq_1.c1)) as subq_2
      where (subq_2.c0 >
-- 714481123
 subq_1.c1) 
        or (((1=1)) 
          and (EXISTS (
            select  
                subq_2.c0 as c0
              from 
                students as ref_9
              where (subq_1.c0 <
-- 1277511625
 cast(null as DOUBLE)) 
                or ((1=1)))))))
select  
    subq_3.c0 as c0, 
    CHAR
-- 1654435776
(
      cast(subq_3.c7 as DOUBLE)) as c1, 
    subq_3.c3 as c2, 
    case when EXISTS (
        select  
            ref_14.c1 as c0, 
            ref_14.c3 as c1
          from 
            students as ref_13
                inner join jennifer_0 as ref_14
                on (ref_14.c6 LIKE
-- 13146790
 subq_3.c0)
              inner join jennifer_1 as ref_15
              on (ref_14.c0 = ref_15.c0 )
          where (ref_14.c3 is NULL) 
            or ((1<>1))) then subq_3.c2 else subq_3.c2 end
       as c3, 
    subq_3.c5 as c4, 
    subq_3.c0 as c5, 
    subq_3.c4 as c6, 
    RPAD
-- 1543678155
(
      cast(subq_3.c5 as DOUBLE),
      cast(subq_3.c6 as DOUBLE)) as c7, 
    subq_3.c6 as c8, 
    subq_3.c7 as c9, 
    subq_3.c7 as c10, 
    subq_3.c2 as c11, 
    subq_3.c4 as c12, 
    ROUND
-- 1218272784
(
      cast(case when subq_3.c0 <=
-- 2112043682
 subq_3.c7 then cast(null as DOUBLE) else cast(null as DOUBLE) end
         as DOUBLE)) as c13
  from 
    (select  
          ref_11.student_id as c0, 
          ref_11.student_id as c1, 
          ref_11.student_id as c2, 
          ref_11.student_id as c3, 
          ref_11.student_id as c4, 
          ref_11.student_id as c5, 
          ref_10.student_id as c6, 
          ref_11.student_id as c7
        from 
          students as ref_10
            inner join students as ref_11
            on (ref_11.student_id >
-- 714481123
 ref_10.student_id)
        where EXISTS (
          select  
              ref_10.student_id as c0, 
              ref_11.student_id as c1, 
              ref_11.student_id as c2, 
              ref_12.student_id as c3, 
              ref_12.student_id as c4, 
              ref_10.student_id as c5, 
              41 as c6, 
              ref_11.student_id as c7
            from 
              students as ref_12
            where ref_11.student_id !=
-- 727843428
 cast(null as DOUBLE))) as subq_3
  where (select student_id from students)
       <>
-- 423401433
 subq_3.c7
