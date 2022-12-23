WITH 
jennifer_0 AS (select  
    ExtractValue
-- 498236300
(
      cast(subq_0.c0 as TEXT),
      cast(subq_0.c0 as TEXT)) as c0
  from 
    (select  
          case when EXISTS (
              select  
                  ref_1.student_id2 as c0, 
                  ref_1.student_id as c1, 
                  ref_1.student_id as c2, 
                  ref_1.student_id2 as c3, 
                  ref_0.student_id2 as c4, 
                  ref_0.student_id as c5, 
                  ref_1.student_id2 as c6
                from 
                  students as ref_1
                where ref_1.student_id LIKE
-- 1159009628
 ref_1.student_id) then ref_0.student_id2 else ref_0.student_id2 end
             as c0
        from 
          students as ref_0
        where (ref_0.student_id MOD
-- 1544928980
 (select student_id from students)
              ) 
          or ((ref_0.student_id is not NULL) 
            or ((cast(null as DOUBLE) >=
-- 1184154882
 ref_0.student_id) 
              or (cast(null as TEXT) LIKE
-- 744970809
 ref_0.student_id)))) as subq_0
  where case when case when cast(null as DOUBLE) <
-- 802333329
 (select student_id from students)
               then subq_0.c0 else subq_0.c0 end
           is not NULL then case when cast(null as DOUBLE) <
-- 802333329
 RIGHT
-- 1501047577
(
            cast(subq_0.c0 as TEXT),
            cast(cast(null as DOUBLE) as DOUBLE)) then subq_0.c0 else subq_0.c0 end
         else case when cast(null as DOUBLE) <
-- 802333329
 RIGHT
-- 1501047577
(
            cast(subq_0.c0 as TEXT),
            cast(cast(null as DOUBLE) as DOUBLE)) then subq_0.c0 else subq_0.c0 end
         end
       is not NULL)
select  
    ref_3.student_id2 as c0, 
    ref_3.student_id2 as c1, 
    ref_4.student_id as c2, 
    (select student_id2 from students)
       as c3, 
    subq_1.c2 as c4, 
    case when subq_1.c4 LIKE
-- 950361526
 ref_4.student_id2 then ref_4.student_id2 else ref_4.student_id2 end
       as c5, 
    ref_3.student_id2 as c6, 
    ref_4.student_id as c7, 
    ref_7.student_id as c8, 
    ref_2.c0 as c9, 
    ref_2.c0 as c10, 
    (select student_id from students)
       as c11, 
    cast(coalesce(ref_4.student_id,
      subq_1.c0) as DOUBLE) as c12, 
    ref_8.student_id2 as c13, 
    (select student_id from students)
       as c14, 
    subq_1.c0 as c15, 
    77 as c16, 
    ref_4.student_id as c17, 
    ref_4.student_id as c18, 
    59 as c19, 
    ref_7.student_id2 as c20
  from 
    jennifer_0 as ref_2
        right join students as ref_3
            left join students as ref_4
            on ((ref_4.student_id >
-- 1568713979
 ref_4.student_id) 
                and (EXISTS (
                  select  
                      ref_5.student_id as c0, 
                      ref_4.student_id as c1
                    from 
                      students as ref_5
                    where EXISTS (
                      select  
                          ref_4.student_id as c0, 
                          ref_4.student_id as c1, 
                          ref_3.student_id as c2
                        from 
                          students as ref_6
                        where ((1=1)) 
                          or ((1<>1))))))
          left join students as ref_7
          on (ref_7.student_id <>
-- 1129643180
 ref_4.student_id)
        on ((ref_7.student_id <>
-- 1129643180
 (select student_id from students)
                ) 
            and (ref_7.student_id2 is not NULL))
      left join students as ref_8
        left join (select  
              (select student_id from students)
                 as c0, 
              52 as c1, 
              ref_10.student_id as c2, 
              (select student_id2 from students)
                 as c3, 
              ref_10.student_id as c4, 
              ref_10.student_id as c5
            from 
              jennifer_0 as ref_9
                inner join students as ref_10
                on (ref_10.student_id ==
-- 589494289
 ref_10.student_id)
            where ref_9.c0 is NULL) as subq_1
        on (((1=1)) 
            or (subq_1.c5 >
-- 1568713979
 ref_8.student_id))
      on (ref_3.student_id = ref_8.student_id )
  where (1=1)
