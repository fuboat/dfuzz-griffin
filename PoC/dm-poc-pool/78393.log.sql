WITH 
jennifer_0 AS (select  
    ref_0.student_id2 as c0
  from 
    students as ref_0
  where ref_0.student_id LIKE
-- 886256344
 ref_0.student_id), 

jennifer_1 AS (select  
    subq_0.c1 as c0, 
    90 as c1, 
    subq_0.c2 as c2
  from 
    (select  
          cast(nullif(60,
            99) as INT) as c0, 
          ref_1.student_id2 as c1, 
          ref_1.student_id as c2, 
          ref_1.student_id as c3
        from 
          students as ref_1
        where (ref_1.student_id2 LIKE
-- 748034084
 ref_1.student_id) 
          or (ref_1.student_id <>
-- 75263240
 ref_1.student_id)) as subq_0
  where (subq_0.c3 <=
-- 939998119
 subq_0.c3) 
    and (subq_0.c3 <>
-- 75263240
 subq_0.c3)), 

jennifer_2 AS (select  
    subq_1.c2 as c0
  from 
    (select  
          ref_2.student_id2 as c0, 
          ref_2.student_id as c1, 
          case when (ref_2.student_id =
-- 1020981889
 ref_2.student_id) 
              and ((ref_2.student_id MOD
-- 1768956932
 ref_2.student_id) 
                or (EXISTS (
                  select  
                      ref_2.student_id as c0, 
                      ref_3.student_id as c1, 
                      ref_2.student_id as c2, 
                      ref_2.student_id as c3
                    from 
                      students as ref_3
                    where ref_2.student_id2 LIKE
-- 1485482816
 ref_3.student_id2))) then (select student_id from students)
               else (select student_id from students)
               end
             as c2
        from 
          students as ref_2
        where (ref_2.student_id LIKE
-- 753151054
 ref_2.student_id2) 
          or ((EXISTS (
              select  
                  ref_2.student_id2 as c0, 
                  ref_4.student_id2 as c1
                from 
                  students as ref_4
                where ref_2.student_id2 is NULL)) 
            and (ref_2.student_id >=
-- 1746623578
 ref_2.student_id))) as subq_1
  where cast(coalesce(subq_1.c2,
      ISDATE
-- 750185838
(
        cast(subq_1.c2 as DOUBLE))) as DOUBLE) <
-- 1879285455
 subq_1.c2)
select  
    ref_8.c2 as c0, 
    subq_2.c0 as c1, 
    case when (select student_id from students)
           is NULL then ref_8.c0 else ref_8.c0 end
       as c2, 
    ref_8.c1 as c3, 
    subq_2.c2 as c4, 
    ref_8.c2 as c5, 
    subq_2.c2 as c6, 
    (select student_id2 from students)
       as c7, 
    ref_8.c1 as c8, 
    ref_8.c0 as c9, 
    (select student_id2 from students)
       as c10, 
    subq_2.c3 as c11, 
    ref_8.c1 as c12, 
    ref_8.c2 as c13, 
    ref_8.c2 as c14, 
    ref_8.c0 as c15, 
    case when subq_2.c1 >=
-- 1746623578
 ref_8.c2 then ref_8.c2 else ref_8.c2 end
       as c16
  from 
    (select  
            ref_6.student_id2 as c0, 
            ref_6.student_id as c1, 
            ref_6.student_id as c2, 
            ref_6.student_id2 as c3
          from 
            students as ref_5
              inner join students as ref_6
                right join students as ref_7
                on ((1<>1))
              on ((ref_5.student_id MOD
-- 1768956932
 ref_5.student_id) 
                  and (((ref_6.student_id <>
-- 75263240
 ref_7.student_id) 
                      and (ref_7.student_id ==
-- 1666878638
 ref_6.student_id)) 
                    and ((1<>1))))
          where (ref_5.student_id !=
-- 1249350256
 ref_6.student_id) 
            and (ref_6.student_id <=
-- 939998119
 ref_7.student_id)) as subq_2
      right join jennifer_1 as ref_8
      on ((1<>1))
  where ((subq_2.c3 LIKE
-- 748034084
 (select student_id from students)
          ) 
      or (((ref_8.c2 is not NULL) 
          or (ref_8.c2 =
-- 1020981889
 subq_2.c2)) 
        and (subq_2.c2 >
-- 80147293
 subq_2.c1))) 
    or (((1=1)) 
      or (((subq_2.c2 =
-- 1020981889
 subq_2.c1) 
          or (EXISTS (
            select  
                ref_8.c2 as c0, 
                ref_8.c2 as c1, 
                (select student_id2 from students)
                   as c2
              from 
                jennifer_2 as ref_9
              where ref_9.c0 >=
-- 1746623578
 subq_2.c2))) 
        or (EXISTS (
          select  
              ref_10.c0 as c0, 
              subq_2.c1 as c1, 
              92 as c2, 
              ref_8.c2 as c3, 
              ref_10.c0 as c4, 
              subq_2.c0 as c5, 
              subq_2.c1 as c6
            from 
              jennifer_2 as ref_10
            where (EXISTS (
                select  
                    ref_11.student_id2 as c0, 
                    (select student_id from students)
                       as c1
                  from 
                    students as ref_11
                  where ref_10.c0 <=
-- 939998119
 ref_8.c2)) 
              or (subq_2.c2 =
-- 1020981889
 subq_2.c1)))))
