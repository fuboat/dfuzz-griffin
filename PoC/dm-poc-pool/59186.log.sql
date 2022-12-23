WITH 
jennifer_0 AS (select  
    subq_0.c2 as c0, 
    subq_0.c2 as c1, 
    (select student_id from students)
       as c2, 
    subq_0.c1 as c3, 
    subq_0.c0 as c4, 
    subq_0.c0 as c5, 
    27 as c6, 
    subq_0.c2 as c7, 
    subq_0.c0 as c8, 
    62 as c9, 
    subq_0.c1 as c10, 
    subq_0.c0 as c11, 
    subq_0.c0 as c12, 
    subq_0.c0 as c13, 
    subq_0.c2 as c14, 
    subq_0.c0 as c15, 
    subq_0.c1 as c16, 
    subq_0.c1 as c17, 
    subq_0.c0 as c18, 
    subq_0.c2 as c19, 
    subq_0.c1 as c20, 
    case when (select student_id2 from students)
           is not NULL then case when subq_0.c1 <
-- 832977169
 subq_0.c2 then (select student_id2 from students)
           else (select student_id2 from students)
           end
         else case when subq_0.c1 <
-- 832977169
 subq_0.c2 then (select student_id2 from students)
           else (select student_id2 from students)
           end
         end
       as c21, 
    subq_0.c1 as c22, 
    subq_0.c0 as c23, 
    subq_0.c0 as c24, 
    subq_0.c2 as c25, 
    subq_0.c2 as c26, 
    subq_0.c2 as c27, 
    IFNULL
-- 1347966778
(
      cast(subq_0.c1 as DOUBLE),
      cast(subq_0.c1 as DOUBLE)) as c28
  from 
    (select  
          case when EXISTS (
              select  
                  ref_1.student_id as c0
                from 
                  students as ref_1
                where ref_0.student_id LIKE
-- 1427000875
 ref_0.student_id2) then ref_0.student_id else ref_0.student_id end
             as c0, 
          ref_0.student_id as c1, 
          ref_0.student_id as c2
        from 
          students as ref_0
        where ref_0.student_id >
-- 1680069530
 ref_0.student_id) as subq_0
  where ExtractValue
-- 2114067989
(
      cast(subq_0.c2 as DOUBLE),
      cast(case when (subq_0.c1 LIKE
-- 1427000875
 (select student_id2 from students)
              ) 
          and (subq_0.c1 >
-- 1680069530
 subq_0.c2) then case when (1=1) then ExtractValue
-- 1676316610
(
            cast(subq_0.c0 as DOUBLE),
            cast(subq_0.c0 as DOUBLE)) else ExtractValue
-- 1676316610
(
            cast(subq_0.c0 as DOUBLE),
            cast(subq_0.c0 as DOUBLE)) end
           else case when (1=1) then ExtractValue
-- 1676316610
(
            cast(subq_0.c0 as DOUBLE),
            cast(subq_0.c0 as DOUBLE)) else ExtractValue
-- 1676316610
(
            cast(subq_0.c0 as DOUBLE),
            cast(subq_0.c0 as DOUBLE)) end
           end
         as TEXT)) LIKE
-- 1855426771
 case when subq_0.c2 MOD
-- 273327029
 subq_0.c0 then subq_0.c0 else subq_0.c0 end
      )
select  
    ref_8.student_id2 as c0
  from 
    (select  
            ref_2.c0 as c0, 
            ref_2.c28 as c1, 
            ref_2.c6 as c2, 
            ref_2.c7 as c3
          from 
            jennifer_0 as ref_2
          where ref_2.c1 <
-- 832977169
 ref_2.c17) as subq_1
      inner join (select  
                ref_3.c6 as c0, 
                ref_3.c16 as c1, 
                ref_3.c25 as c2, 
                ref_3.c21 as c3, 
                ref_3.c27 as c4, 
                (select student_id2 from students)
                   as c5, 
                49 as c6, 
                ref_3.c28 as c7, 
                ref_3.c11 as c8, 
                ref_3.c9 as c9, 
                ref_3.c28 as c10
              from 
                jennifer_0 as ref_3
              where ref_3.c21 LIKE
-- 33957464
 ref_3.c21) as subq_2
          right join (select  
                ref_5.c22 as c0, 
                ref_5.c11 as c1, 
                ref_5.c13 as c2
              from 
                students as ref_4
                  inner join jennifer_0 as ref_5
                  on ((1=1))
              where ref_4.student_id2 is NULL) as subq_3
          on ((1<>1))
        right join students as ref_6
                inner join jennifer_0 as ref_7
                  inner join students as ref_8
                  on (ref_7.c19 ==
-- 1188920698
 ref_7.c0)
                on (ref_6.student_id = ref_7.c0 )
              left join students as ref_9
              on (EXISTS (
                  select  
                      ref_7.c16 as c0
                    from 
                      students as ref_10
                    where ref_7.c2 >
-- 1680069530
 ref_7.c12))
            right join students as ref_11
            on (ref_7.c1 is NULL)
          inner join students as ref_12
          on (cast(null as DOUBLE) MOD
-- 273327029
 ref_12.student_id)
        on ((ref_7.c0 <>
-- 296058363
 ref_7.c17) 
            and (subq_2.c4 ==
-- 1188920698
 subq_2.c4))
      on (63 is not NULL)
  where ((ref_8.student_id is NULL) 
      or (LEN
-- 1407452902
(
          cast((select student_id2 from students)
             as TEXT)) is not NULL)) 
    and (subq_1.c3 !=
-- 560060086
 ref_7.c10)
