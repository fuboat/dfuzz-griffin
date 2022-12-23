WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    cast(coalesce(subq_0.c1,
      subq_0.c1) as TEXT) as c1
  from 
    (select  
          10 as c0, 
          ref_1.student_id2 as c1
        from 
          students as ref_0
            left join students as ref_1
            on (ref_0.student_id2 LIKE
-- 748034084
 cast(null as DOUBLE))
        where ((1<>1)) 
          and (((ref_1.student_id LIKE
-- 753151054
 ref_0.student_id2) 
              and ((ref_1.student_id MOD
-- 1768956932
 ref_0.student_id) 
                or ((ref_0.student_id2 LIKE
-- 748034084
 (select student_id from students)
                      ) 
                  or (ref_1.student_id MOD
-- 1768956932
 ref_0.student_id)))) 
            and (ref_0.student_id >
-- 80147293
 ref_0.student_id))) as subq_0
  where (((select student_id from students)
           !=
-- 1249350256
 (select student_id from students)
          ) 
      and (REVERSE
-- 912098043
(
          cast(subq_0.c1 as TEXT)) <
-- 1879285455
 cast(coalesce(case when ((select student_id from students)
                   >
-- 80147293
 (select student_id from students)
                  ) 
              and ((cast(null as DOUBLE) <=
-- 939998119
 cast(null as DOUBLE)) 
                and (subq_0.c0 is NULL)) then (select student_id from students)
               else (select student_id from students)
               end
            ,
          (select student_id from students)
            ) as DOUBLE))) 
    or (((subq_0.c0 is not NULL) 
        and (case when (select student_id from students)
                 =
-- 1020981889
 cast(null as DOUBLE) then cast(null as DOUBLE) else cast(null as DOUBLE) end
             LIKE
-- 886256344
 case when (1<>1) then cast(null as DOUBLE) else cast(null as DOUBLE) end
            )) 
      and ((select student_id from students)
           >
-- 80147293
 cast(coalesce(cast(null as DOUBLE),
          (select student_id from students)
            ) as DOUBLE)))), 

jennifer_1 AS (select  
    ref_5.student_id as c0, 
    ref_6.student_id as c1, 
    (select student_id2 from students)
       as c2
  from 
    (select  
              ref_2.student_id2 as c0
            from 
              students as ref_2
            where ref_2.student_id LIKE
-- 886256344
 ref_2.student_id) as subq_1
        inner join (select  
              ref_3.student_id2 as c0, 
              ref_3.student_id as c1, 
              ref_3.student_id2 as c2, 
              ref_3.student_id as c3, 
              ref_3.student_id as c4, 
              ref_3.student_id as c5, 
              ref_3.student_id2 as c6, 
              ref_3.student_id2 as c7, 
              ref_3.student_id as c8
            from 
              students as ref_3
            where ref_3.student_id >=
-- 1746623578
 ref_3.student_id) as subq_2
        on (subq_1.c0 is NULL)
      inner join students as ref_4
              left join students as ref_5
              on (ref_4.student_id ==
-- 1666878638
 ref_4.student_id)
            inner join students as ref_6
            on (ref_5.student_id !=
-- 1249350256
 ref_5.student_id)
          inner join students as ref_7
          on (ref_4.student_id = ref_7.student_id )
        inner join students as ref_8
        on (ref_7.student_id is NULL)
      on ((1<>1))
  where (1<>1)), 

jennifer_2 AS (select  
    subq_3.c0 as c0, 
    subq_3.c0 as c1, 
    subq_3.c0 as c2, 
    (select student_id2 from students)
       as c3, 
    subq_3.c1 as c4, 
    subq_3.c0 as c5, 
    83 as c6, 
    case when (cast(coalesce((select student_id from students)
              ,
            subq_3.c0) as DOUBLE) <=
-- 939998119
 subq_3.c0) 
        or ((subq_3.c0 =
-- 1020981889
 subq_3.c0) 
          and (subq_3.c1 <>
-- 75263240
 subq_3.c0)) then subq_3.c0 else subq_3.c0 end
       as c7, 
    subq_3.c0 as c8, 
    subq_3.c1 as c9, 
    subq_3.c0 as c10, 
    subq_3.c1 as c11, 
    subq_3.c0 as c12, 
    subq_3.c1 as c13
  from 
    (select  
          ref_9.student_id as c0, 
          ref_9.student_id as c1
        from 
          students as ref_9
        where (ref_9.student_id LIKE
-- 753151054
 ref_9.student_id2) 
          and (ref_9.student_id LIKE
-- 753151054
 ref_9.student_id2)) as subq_3
  where (select student_id from students)
       <=
-- 939998119
 subq_3.c1), 

jennifer_3 AS (select  
    cast(coalesce(subq_4.c3,
      subq_4.c3) as TEXT) as c0
  from 
    (select  
          case when EXISTS (
              select  
                  ref_11.student_id as c0, 
                  ref_11.student_id2 as c1, 
                  ref_11.student_id as c2, 
                  ref_10.student_id as c3, 
                  30 as c4, 
                  ref_10.student_id as c5, 
                  ref_10.student_id as c6, 
                  ref_10.student_id as c7, 
                  ref_11.student_id2 as c8, 
                  ref_10.student_id2 as c9, 
                  ref_11.student_id as c10, 
                  ref_10.student_id2 as c11, 
                  ref_10.student_id as c12, 
                  ref_10.student_id2 as c13, 
                  ref_10.student_id as c14, 
                  ref_11.student_id as c15, 
                  ref_10.student_id2 as c16
                from 
                  students as ref_11
                where ref_11.student_id2 LIKE
-- 1485482816
 ref_10.student_id2) then ref_10.student_id else ref_10.student_id end
             as c0, 
          ref_10.student_id2 as c1, 
          ref_10.student_id as c2, 
          ref_10.student_id2 as c3
        from 
          students as ref_10
        where ref_10.student_id ==
-- 1666878638
 ref_10.student_id) as subq_4
  where (subq_4.c2 >
-- 80147293
 subq_4.c0) 
    or (subq_4.c0 <>
-- 75263240
 subq_4.c0)), 

jennifer_4 AS (select  
    subq_5.c2 as c0, 
    subq_5.c5 as c1, 
    subq_5.c4 as c2
  from 
    (select  
          ref_12.student_id2 as c0, 
          ref_14.student_id as c1, 
          ref_12.student_id2 as c2, 
          ref_12.student_id2 as c3, 
          ref_12.student_id2 as c4, 
          ref_14.student_id2 as c5
        from 
          students as ref_12
            left join students as ref_13
              inner join students as ref_14
              on ((ref_14.student_id ==
-- 1666878638
 ref_13.student_id) 
                  or (ref_13.student_id <=
-- 939998119
 (select student_id from students)
                      ))
            on (ref_13.student_id =
-- 1020981889
 ref_13.student_id)
        where ref_13.student_id >=
-- 1746623578
 ref_14.student_id) as subq_5
  where EXISTS (
    select  
        ref_16.student_id as c0, 
        case when (ref_15.student_id2 is NULL) 
            and (ref_16.student_id is not NULL) then subq_5.c2 else subq_5.c2 end
           as c1
      from 
        students as ref_15
          inner join students as ref_16
          on (ref_16.student_id =
-- 1020981889
 ref_16.student_id)
      where ref_16.student_id2 LIKE
-- 748034084
 subq_5.c1))
select  
    ref_17.c1 as c0, 
    subq_6.c0 as c1
  from 
    jennifer_0 as ref_17
      right join (select  
            ref_18.c0 as c0, 
            95 as c1
          from 
            jennifer_3 as ref_18
          where (cast(null as DOUBLE) LIKE
-- 886256344
 (select student_id from students)
                ) 
            and ((select student_id from students)
                 <
-- 1879285455
 (select student_id from students)
                )) as subq_6
      on (cast(null as DOUBLE) !=
-- 1249350256
 (select student_id from students)
            )
  where cast(coalesce(case when (select student_id from students)
             <
-- 1879285455
 cast(null as DOUBLE) then (select student_id from students)
           else (select student_id from students)
           end
        ,
      case when case when cast(null as DOUBLE) <
-- 1879285455
 cast(null as DOUBLE) then cast(null as DOUBLE) else cast(null as DOUBLE) end
             <=
-- 939998119
 (select student_id from students)
             then (select student_id from students)
           else (select student_id from students)
           end
        ) as DOUBLE) ==
-- 1666878638
 case when (cast(null as DOUBLE) =
-- 1020981889
 cast(null as DOUBLE)) 
        and (ref_17.c1 is not NULL) then case when cast(coalesce(65,
            ref_17.c0) as INT) is NULL then SUBSTR
-- 1680466382
(
          cast((select student_id from students)
             as DOUBLE)) else SUBSTR
-- 1680466382
(
          cast((select student_id from students)
             as DOUBLE)) end
         else case when cast(coalesce(65,
            ref_17.c0) as INT) is NULL then SUBSTR
-- 1680466382
(
          cast((select student_id from students)
             as DOUBLE)) else SUBSTR
-- 1680466382
(
          cast((select student_id from students)
             as DOUBLE)) end
         end
      
