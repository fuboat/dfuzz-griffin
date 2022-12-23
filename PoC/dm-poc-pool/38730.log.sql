WITH 
jennifer_0 AS (select  
    subq_0.c4 as c0, 
    subq_0.c0 as c1, 
    subq_0.c7 as c2
  from 
    (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id2 as c2, 
          ref_0.student_id as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id as c5, 
          ref_0.student_id2 as c6, 
          ref_0.student_id as c7, 
          ref_0.student_id as c8, 
          ref_0.student_id as c9, 
          ref_0.student_id as c10
        from 
          students as ref_0
        where ref_0.student_id =
-- 47830643
 ref_0.student_id) as subq_0
  where case when (subq_0.c2 LIKE
-- 656184096
 subq_0.c3) 
        or ((subq_0.c3 <=
-- 2087770711
 subq_0.c8) 
          and (subq_0.c8 <
-- 891528784
 subq_0.c3)) then subq_0.c2 else subq_0.c2 end
       LIKE
-- 656184096
 subq_0.c8), 

jennifer_1 AS (select  
    subq_1.c0 as c0, 
    case when (1=1) then subq_1.c0 else subq_1.c0 end
       as c1, 
    subq_1.c1 as c2
  from 
    (select  
          ref_4.student_id2 as c0, 
          ExtractValue
-- 811507986
(
            cast(ref_2.student_id as DOUBLE),
            cast(ref_4.student_id2 as TEXT)) as c1
        from 
          students as ref_1
              left join students as ref_2
                inner join students as ref_3
                on (ref_2.student_id2 is NULL)
              on (ref_1.student_id = ref_3.student_id )
            inner join students as ref_4
              inner join students as ref_5
              on (ref_4.student_id >=
-- 1991241042
 ref_4.student_id)
            on (ref_1.student_id LIKE
-- 610645107
 ref_4.student_id2)
        where ref_3.student_id >
-- 976668784
 ref_5.student_id) as subq_1
  where subq_1.c1 >=
-- 1991241042
 subq_1.c1), 

jennifer_2 AS (select  
    RTRIM
-- 1104028380
(
      cast(cast(null as DOUBLE) as DOUBLE),
      cast(case when cast(null as DOUBLE) =
-- 47830643
 (select student_id from students)
             then cast(coalesce((select student_id from students)
            ,
          (select student_id from students)
            ) as DOUBLE) else cast(coalesce((select student_id from students)
            ,
          (select student_id from students)
            ) as DOUBLE) end
         as DOUBLE)) as c0, 
    REPLICATE
-- 371591002
(
      cast((select student_id from students)
         as DOUBLE),
      cast(cast(coalesce(cast(null as DOUBLE),
        case when cast(null as DOUBLE) >
-- 976668784
 cast(null as DOUBLE) then (select student_id from students)
             else (select student_id from students)
             end
          ) as DOUBLE) as DOUBLE)) as c1, 
    subq_2.c0 as c2, 
    case when ((EXISTS (
            select  
                subq_2.c0 as c0, 
                ref_8.student_id as c1, 
                ref_8.student_id2 as c2, 
                subq_2.c0 as c3
              from 
                students as ref_8
              where (cast(null as DOUBLE) >=
-- 1991241042
 ref_8.student_id) 
                or (ref_8.student_id <=
-- 2087770711
 ref_8.student_id))) 
          and ((select student_id from students)
               <
-- 891528784
 (select student_id from students)
              )) 
        or (case when (select student_id from students)
                 <
-- 891528784
 cast(null as DOUBLE) then (select student_id from students)
               else (select student_id from students)
               end
             =
-- 47830643
 (select student_id from students)
            ) then subq_2.c0 else subq_2.c0 end
       as c3, 
    subq_2.c0 as c4, 
    subq_2.c0 as c5, 
    subq_2.c0 as c6, 
    case when (select student_id from students)
           <
-- 891528784
 cast(null as DOUBLE) then subq_2.c0 else subq_2.c0 end
       as c7, 
    (select student_id from students)
       as c8, 
    subq_2.c0 as c9, 
    subq_2.c0 as c10, 
    case when case when (select student_id from students)
               >=
-- 1991241042
 cast(null as DOUBLE) then cast(null as DOUBLE) else cast(null as DOUBLE) end
           <>
-- 1026201114
 (select student_id from students)
           then subq_2.c0 else subq_2.c0 end
       as c11
  from 
    (select  
          case when EXISTS (
              select  
                  57 as c0, 
                  ref_6.student_id2 as c1
                from 
                  students as ref_7
                where ((((1<>1)) 
                      and ((((1=1)) 
                          or ((ref_6.student_id =
-- 47830643
 ref_7.student_id) 
                            or (ref_6.student_id LIKE
-- 1827946632
 cast(null as DOUBLE)))) 
                        and (ref_6.student_id <>
-- 1026201114
 ref_7.student_id))) 
                    or ((1<>1))) 
                  and (ref_6.student_id =
-- 47830643
 ref_6.student_id)) then ref_6.student_id2 else ref_6.student_id2 end
             as c0
        from 
          students as ref_6
        where ((ref_6.student_id ==
-- 158535326
 ref_6.student_id) 
            and (ref_6.student_id is not NULL)) 
          or (ref_6.student_id LIKE
-- 610645107
 cast(null as TEXT))) as subq_2
  where case when (1=1) then (select student_id from students)
         else (select student_id from students)
         end
       =
-- 47830643
 case when EXISTS (
        select  
            subq_2.c0 as c0, 
            subq_2.c0 as c1
          from 
            students as ref_9
          where ref_9.student_id ==
-- 158535326
 ref_9.student_id) then (select student_id from students)
         else (select student_id from students)
         end
      ), 

jennifer_3 AS (select  
    subq_3.c1 as c0, 
    subq_3.c0 as c1, 
    subq_3.c1 as c2
  from 
    (select  
          ref_10.student_id2 as c0, 
          ref_11.student_id as c1
        from 
          students as ref_10
            left join students as ref_11
            on (ref_11.student_id2 LIKE
-- 1255251761
 ref_11.student_id2)
        where ref_11.student_id2 LIKE
-- 656184096
 ref_10.student_id) as subq_3
  where cast(null as DOUBLE) <>
-- 1026201114
 subq_3.c1)
select  
    subq_4.c1 as c0
  from 
    (select  
          ref_12.c2 as c0, 
          ref_12.c0 as c1, 
          ref_12.c2 as c2, 
          ref_13.student_id as c3, 
          ref_13.student_id as c4, 
          ref_13.student_id as c5, 
          ref_13.student_id as c6, 
          ref_12.c2 as c7, 
          ref_12.c2 as c8, 
          ref_13.student_id2 as c9
        from 
          jennifer_1 as ref_12
            left join students as ref_13
            on (EXISTS (
                select  
                    ref_14.c10 as c0, 
                    ref_14.c5 as c1, 
                    ref_13.student_id2 as c2, 
                    ref_14.c4 as c3, 
                    ref_13.student_id as c4
                  from 
                    jennifer_2 as ref_14
                  where (ref_14.c8 >=
-- 1991241042
 ref_12.c2) 
                    and (ref_14.c8 >
-- 976668784
 ref_12.c2)))
        where ref_12.c0 LIKE
-- 656184096
 ref_12.c2) as subq_4
  where (((select student_id from students)
           ==
-- 158535326
 subq_4.c5) 
      or (subq_4.c8 !=
-- 757950880
 subq_4.c7)) 
    and ((1<>1))
