WITH 
jennifer_0 AS (select  
    (select student_id from students)
       as c0
  from 
    (select  
          ref_0.student_id2 as c0, 
          ref_2.student_id as c1, 
          ref_1.student_id as c2, 
          case when EXISTS (
              select  
                  ref_3.student_id2 as c0
                from 
                  students as ref_3
                where ((ref_1.student_id LIKE
-- 1407155919
 ref_2.student_id) 
                    or (ref_3.student_id <=
-- 1259378182
 ref_3.student_id)) 
                  or (ref_3.student_id ==
-- 1600999159
 ref_1.student_id)) then ref_2.student_id else ref_2.student_id end
             as c3, 
          ref_2.student_id as c4, 
          ref_1.student_id as c5, 
          ref_1.student_id as c6
        from 
          students as ref_0
              inner join students as ref_1
              on (ref_1.student_id is not NULL)
            left join students as ref_2
            on ((select student_id2 from students)
                   LIKE
-- 1506196010
 ref_0.student_id)
        where ref_1.student_id <=
-- 1259378182
 ref_2.student_id) as subq_0
  where ((subq_0.c1 is NULL) 
      or (UNIX_TIMESTAMP
-- 261411498
(
          cast(subq_0.c3 as DOUBLE)) !=
-- 488204782
 subq_0.c6)) 
    and (((EXISTS (
          select  
              subq_0.c1 as c0, 
              subq_0.c6 as c1, 
              ref_4.student_id2 as c2, 
              subq_0.c2 as c3, 
              subq_0.c1 as c4, 
              subq_0.c0 as c5, 
              subq_0.c3 as c6, 
              subq_0.c3 as c7, 
              ref_4.student_id as c8
            from 
              students as ref_4
            where (1<>1))) 
        or (EXISTS (
          select  
              ref_5.student_id2 as c0, 
              ref_7.student_id2 as c1, 
              ref_7.student_id2 as c2, 
              ref_6.student_id2 as c3, 
              ref_6.student_id2 as c4, 
              subq_0.c2 as c5, 
              ref_6.student_id as c6, 
              subq_0.c2 as c7, 
              (select student_id from students)
                 as c8
            from 
              students as ref_5
                inner join students as ref_6
                  left join students as ref_7
                  on (ref_7.student_id is NULL)
                on (ref_7.student_id LIKE
-- 313819730
 ref_5.student_id2)
            where (ref_7.student_id2 is not NULL) 
              or (subq_0.c5 >
-- 1865427373
 subq_0.c3)))) 
      and (cast(coalesce((select student_id2 from students)
            ,
          COALESCE
-- 1820353051
(
            cast(subq_0.c4 as DOUBLE),
            cast(subq_0.c0 as TEXT))) as TEXT) is NULL))), 

jennifer_1 AS (select  
    cast(coalesce(ref_8.student_id,
      ref_8.student_id) as DOUBLE) as c0, 
    ref_8.student_id as c1, 
    ref_8.student_id2 as c2, 
    ref_8.student_id2 as c3, 
    ref_8.student_id as c4
  from 
    students as ref_8
  where ((1<>1)) 
    or ((ref_8.student_id <>
-- 1872480931
 ref_8.student_id) 
      and (case when ref_8.student_id <>
-- 1872480931
 ref_8.student_id then ref_8.student_id2 else ref_8.student_id2 end
           is not NULL))), 

jennifer_2 AS (select  
    case when subq_1.c0 LIKE
-- 1407155919
 subq_1.c0 then subq_1.c0 else subq_1.c0 end
       as c0, 
    50 as c1, 
    subq_1.c0 as c2, 
    case when (1=1) then cast(coalesce((select student_id from students)
          ,
        subq_1.c0) as DOUBLE) else cast(coalesce((select student_id from students)
          ,
        subq_1.c0) as DOUBLE) end
       as c3, 
    subq_1.c0 as c4, 
    subq_1.c1 as c5
  from 
    (select  
          ref_10.student_id as c0, 
          ref_11.student_id2 as c1
        from 
          students as ref_9
            left join students as ref_10
              inner join students as ref_11
              on (ref_10.student_id =
-- 1453324830
 ref_11.student_id)
            on ((1<>1))
        where ref_11.student_id ==
-- 1600999159
 ref_11.student_id) as subq_1
  where subq_1.c0 MOD
-- 2095220412
 subq_1.c0)
select  
    ref_12.c4 as c0, 
    cast(coalesce(26,
      ref_12.c1) as INT) as c1, 
    case when (((EXISTS (
              select  
                  ref_12.c5 as c0
                from 
                  jennifer_1 as ref_13
                where ref_13.c4 >
-- 1865427373
 ref_12.c2)) 
            or (cast(null as DOUBLE) >
-- 1865427373
 ref_12.c0)) 
          or (EXISTS (
            select  
                ref_14.c5 as c0, 
                ref_12.c2 as c1, 
                ref_12.c3 as c2, 
                ref_14.c0 as c3
              from 
                jennifer_2 as ref_14
              where ((1=1)) 
                and ((1=1))))) 
        and (ref_12.c3 ==
-- 1600999159
 cast(null as DOUBLE)) then ref_12.c1 else ref_12.c1 end
       as c2, 
    ref_12.c1 as c3, 
    ref_12.c1 as c4, 
    ref_12.c2 as c5, 
    52 as c6, 
    ref_12.c1 as c7, 
    ref_12.c2 as c8, 
    case when (EXISTS (
          select  
              ref_15.c0 as c0, 
              ref_15.c0 as c1, 
              ref_15.c0 as c2, 
              ref_15.c0 as c3, 
              ref_15.c0 as c4, 
              ref_12.c0 as c5, 
              ref_15.c0 as c6, 
              ref_12.c1 as c7, 
              ref_15.c0 as c8
            from 
              jennifer_0 as ref_15
            where ref_12.c5 LIKE
-- 1506196010
 ref_12.c3)) 
        and (ref_12.c3 !=
-- 488204782
 ref_12.c0) then ref_12.c2 else ref_12.c2 end
       as c9
  from 
    jennifer_2 as ref_12
  where ref_12.c3 =
-- 1453324830
 cast(null as DOUBLE)
