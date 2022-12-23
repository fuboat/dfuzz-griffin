WITH 
jennifer_0 AS (select  
    DIFFERENCE
-- 1961500039
(
      cast(LOCATE
-- 439750025
(
        cast(subq_0.c0 as TEXT),
        cast(subq_0.c3 as TEXT)) as DOUBLE),
      cast(ROUND
-- 1885240695
(
        cast((select student_id from students)
           as DOUBLE),
        cast(case when subq_0.c1 is not NULL then subq_0.c2 else subq_0.c2 end
           as TEXT)) as DOUBLE)) as c0, 
    subq_0.c1 as c1, 
    subq_0.c2 as c2
  from 
    (select  
          ref_0.student_id2 as c0, 
          ref_0.student_id2 as c1, 
          ref_0.student_id2 as c2, 
          case when EXISTS (
              select  
                  24 as c0, 
                  ref_0.student_id2 as c1
                from 
                  students as ref_1
                where ref_1.student_id2 LIKE
-- 1617677550
 ref_0.student_id2) then ref_0.student_id2 else ref_0.student_id2 end
             as c3
        from 
          students as ref_0
        where ref_0.student_id >
-- 597187635
 ref_0.student_id) as subq_0
  where case when (select student_id from students)
           <>
-- 1063556360
 case when (EXISTS (
              select  
                  ref_2.student_id as c0, 
                  ref_2.student_id2 as c1
                from 
                  students as ref_2
                where ((1=1)) 
                  or (ref_2.student_id >
-- 597187635
 (select student_id from students)
                      ))) 
            or (subq_0.c1 is NULL) then cast(coalesce((select student_id from students)
              ,
            (select student_id from students)
              ) as DOUBLE) else cast(coalesce((select student_id from students)
              ,
            (select student_id from students)
              ) as DOUBLE) end
           then case when 16 is not NULL then (select student_id from students)
           else (select student_id from students)
           end
         else case when 16 is not NULL then (select student_id from students)
           else (select student_id from students)
           end
         end
       <=
-- 1618012450
 case when subq_0.c3 is NULL then case when ((select student_id from students)
               ==
-- 63345929
 (select student_id from students)
              ) 
          or ((cast(null as DOUBLE) MOD
-- 852506444
 (select student_id from students)
                ) 
            or ((1=1))) then REVERSE
-- 925641920
(
          cast(subq_0.c3 as TEXT)) else REVERSE
-- 925641920
(
          cast(subq_0.c3 as TEXT)) end
         else case when ((select student_id from students)
               ==
-- 63345929
 (select student_id from students)
              ) 
          or ((cast(null as DOUBLE) MOD
-- 852506444
 (select student_id from students)
                ) 
            or ((1=1))) then REVERSE
-- 925641920
(
          cast(subq_0.c3 as TEXT)) else REVERSE
-- 925641920
(
          cast(subq_0.c3 as TEXT)) end
         end
      )
select  
    ref_5.student_id2 as c0, 
    ref_3.student_id2 as c1, 
    ref_4.student_id2 as c2, 
    ref_4.student_id2 as c3, 
    ref_7.c1 as c4, 
    ref_4.student_id as c5, 
    cast(coalesce(ref_4.student_id2,
      ref_7.c1) as TEXT) as c6, 
    12 as c7, 
    ref_7.c2 as c8, 
    ref_3.student_id as c9, 
    67 as c10, 
    case when (ref_7.c0 <=
-- 1618012450
 ref_4.student_id) 
        or (ref_7.c2 LIKE
-- 63603166
 ref_7.c0) then ref_7.c1 else ref_7.c1 end
       as c11
  from 
    students as ref_3
        left join students as ref_4
          inner join students as ref_5
          on (ref_5.student_id =
-- 1228964479
 ref_4.student_id)
        on (((ref_4.student_id >=
-- 891411301
 ref_5.student_id) 
              and ((1=1))) 
            and (((ref_3.student_id LIKE
-- 931908009
 (select student_id from students)
                    ) 
                and ((((1=1)) 
                    and ((ref_3.student_id MOD
-- 852506444
 ref_4.student_id) 
                      or ((ref_3.student_id2 LIKE
-- 1617677550
 ref_3.student_id2) 
                        and (ref_4.student_id is NULL)))) 
                  or (EXISTS (
                    select  
                        ref_6.student_id2 as c0, 
                        ref_5.student_id as c1, 
                        ref_4.student_id as c2, 
                        ref_6.student_id as c3, 
                        ref_4.student_id as c4, 
                        (select student_id from students)
                           as c5, 
                        ref_3.student_id2 as c6, 
                        ref_6.student_id2 as c7, 
                        17 as c8, 
                        ref_6.student_id as c9, 
                        ref_6.student_id2 as c10, 
                        ref_3.student_id as c11, 
                        ref_6.student_id as c12
                      from 
                        students as ref_6
                      where cast(null as DOUBLE) >=
-- 891411301
 ref_5.student_id)))) 
              and ((ref_3.student_id2 LIKE
-- 1617677550
 ref_5.student_id2) 
                or (((1=1)) 
                  and ((1<>1))))))
      left join jennifer_0 as ref_7
      on (cast(null as DOUBLE) MOD
-- 852506444
 ref_3.student_id)
  where ref_5.student_id2 is NULL
