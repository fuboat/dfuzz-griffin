WITH 
jennifer_0 AS (select  
    40 as c0, 
    subq_0.c0 as c1
  from 
    (select  
          case when ((((69 is NULL) 
                    and ((((1=1)) 
                        or (ref_0.student_id >=
-- 335486058
 ref_1.student_id)) 
                      and ((1<>1)))) 
                  or (ref_1.student_id MOD
-- 1270186431
 ref_1.student_id)) 
                and (ref_0.student_id ==
-- 1931101489
 ref_1.student_id)) 
              or (EXISTS (
                select  
                    ref_2.student_id2 as c0
                  from 
                    students as ref_2
                  where (ref_1.student_id2 LIKE
-- 1916928191
 ref_2.student_id2) 
                    and (((1=1)) 
                      and ((ref_1.student_id >=
-- 335486058
 ref_2.student_id) 
                        or ((1<>1)))))) then ref_1.student_id else ref_1.student_id end
             as c0
        from 
          students as ref_0
            right join students as ref_1
            on (ref_1.student_id is NULL)
        where (select student_id from students)
             <>
-- 335612604
 ref_0.student_id) as subq_0
  where (subq_0.c0 LIKE
-- 590721820
 (select student_id from students)
        ) 
    and ((EXISTS (
        select  
            (select student_id2 from students)
               as c0, 
            subq_0.c0 as c1, 
            ref_3.student_id2 as c2, 
            ref_3.student_id as c3, 
            subq_0.c0 as c4, 
            subq_0.c0 as c5, 
            subq_0.c0 as c6, 
            subq_0.c0 as c7, 
            subq_0.c0 as c8, 
            subq_0.c0 as c9, 
            ref_3.student_id as c10
          from 
            students as ref_3
          where (1<>1))) 
      or (subq_0.c0 >
-- 928096382
 EXP
-- 1464355903
(
          cast(subq_0.c0 as DOUBLE))))), 

jennifer_1 AS (select  
    subq_1.c9 as c0, 
    subq_1.c3 as c1, 
    subq_1.c6 as c2, 
    subq_1.c2 as c3, 
    80 as c4, 
    subq_1.c4 as c5, 
    case when (subq_1.c6 ==
-- 1931101489
 subq_1.c6) 
        and (subq_1.c2 is NULL) then subq_1.c9 else subq_1.c9 end
       as c6, 
    (select student_id from students)
       as c7, 
    subq_1.c2 as c8, 
    (select student_id2 from students)
       as c9, 
    TRIM
-- 26262331
(
      cast(subq_1.c7 as TEXT)) as c10, 
    subq_1.c7 as c11, 
    case when (subq_1.c0 is not NULL) 
        and (subq_1.c6 >
-- 928096382
 subq_1.c6) then subq_1.c3 else subq_1.c3 end
       as c12, 
    subq_1.c0 as c13, 
    97 as c14, 
    subq_1.c0 as c15, 
    subq_1.c2 as c16, 
    subq_1.c9 as c17, 
    subq_1.c6 as c18, 
    85 as c19, 
    subq_1.c2 as c20, 
    subq_1.c4 as c21, 
    subq_1.c2 as c22, 
    REPLACE
-- 277769586
(
      cast(cast(coalesce(case when (subq_1.c6 =
-- 965234660
 cast(null as DOUBLE)) 
            and (subq_1.c9 LIKE
-- 680720613
 subq_1.c6) then cast(null as TEXT) else cast(null as TEXT) end
          ,
        subq_1.c9) as TEXT) as TEXT),
      cast(case when subq_1.c6 =
-- 965234660
 subq_1.c6 then subq_1.c6 else subq_1.c6 end
         as DOUBLE)) as c23
  from 
    (select  
          ref_4.student_id2 as c0, 
          ref_5.student_id2 as c1, 
          ref_5.student_id2 as c2, 
          ref_6.student_id2 as c3, 
          ref_7.student_id2 as c4, 
          ref_5.student_id2 as c5, 
          ref_5.student_id as c6, 
          ref_6.student_id2 as c7, 
          ref_6.student_id2 as c8, 
          ref_5.student_id2 as c9
        from 
          students as ref_4
                left join students as ref_5
                on ((1<>1))
              inner join students as ref_6
              on (ref_6.student_id <>
-- 335612604
 ref_5.student_id)
            right join students as ref_7
            on (ref_4.student_id >=
-- 335486058
 ref_5.student_id)
        where (1=1)) as subq_1
  where subq_1.c6 >
-- 928096382
 subq_1.c6)
select  
    subq_3.c7 as c0, 
    subq_3.c8 as c1, 
    subq_3.c19 as c2, 
    subq_3.c2 as c3, 
    subq_3.c3 as c4, 
    subq_3.c4 as c5, 
    subq_3.c12 as c6, 
    subq_3.c13 as c7, 
    subq_3.c8 as c8, 
    subq_3.c14 as c9
  from 
    (select  
          subq_2.c4 as c0, 
          subq_2.c3 as c1, 
          subq_2.c2 as c2, 
          subq_2.c2 as c3, 
          subq_2.c4 as c4, 
          subq_2.c0 as c5, 
          subq_2.c2 as c6, 
          subq_2.c2 as c7, 
          subq_2.c0 as c8, 
          subq_2.c5 as c9, 
          subq_2.c0 as c10, 
          subq_2.c4 as c11, 
          subq_2.c1 as c12, 
          subq_2.c3 as c13, 
          subq_2.c1 as c14, 
          subq_2.c1 as c15, 
          subq_2.c1 as c16, 
          85 as c17, 
          subq_2.c0 as c18, 
          60 as c19
        from 
          (select  
                ref_8.student_id as c0, 
                ref_8.student_id as c1, 
                ref_8.student_id2 as c2, 
                ref_8.student_id as c3, 
                ref_8.student_id2 as c4, 
                ref_8.student_id2 as c5
              from 
                students as ref_8
              where ref_8.student_id <
-- 1533193837
 ref_8.student_id) as subq_2
        where EXISTS (
          select  
              ref_9.c1 as c0, 
              ref_9.c1 as c1, 
              ref_9.c1 as c2, 
              ref_9.c1 as c3, 
              ref_9.c0 as c4, 
              ref_9.c1 as c5
            from 
              jennifer_0 as ref_9
                right join students as ref_10
                on (subq_2.c1 LIKE
-- 590721820
 subq_2.c3)
            where ref_10.student_id2 LIKE
-- 680720613
 ref_10.student_id)) as subq_3
  where subq_3.c10 <>
-- 335612604
 subq_3.c5
