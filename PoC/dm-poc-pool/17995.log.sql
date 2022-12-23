WITH 
jennifer_0 AS (select  
    77 as c0, 
    subq_0.c7 as c1, 
    SQRT
-- 627423304
(
      cast(subq_0.c6 as DOUBLE)) as c2, 
    subq_0.c6 as c3
  from 
    (select  
          (select student_id2 from students)
             as c0, 
          ref_1.student_id2 as c1, 
          ref_2.student_id as c2, 
          ref_1.student_id as c3, 
          ref_0.student_id2 as c4, 
          ref_0.student_id as c5, 
          case when (EXISTS (
                select  
                    ref_1.student_id as c0, 
                    ref_0.student_id2 as c1, 
                    ref_2.student_id as c2
                  from 
                    students as ref_3
                  where ((ref_0.student_id <=
-- 487602186
 ref_0.student_id) 
                      and (EXISTS (
                        select  
                            ref_3.student_id as c0, 
                            (select student_id2 from students)
                               as c1, 
                            66 as c2, 
                            ref_2.student_id2 as c3, 
                            ref_2.student_id2 as c4, 
                            ref_0.student_id2 as c5, 
                            ref_0.student_id as c6, 
                            ref_4.student_id as c7
                          from 
                            students as ref_4
                          where ((1<>1)) 
                            or (ref_0.student_id2 LIKE
-- 1268601315
 ref_3.student_id)))) 
                    and ((ref_2.student_id =
-- 233706126
 ref_1.student_id) 
                      or (cast(null as DOUBLE) >=
-- 211118475
 ref_2.student_id)))) 
              or (EXISTS (
                select  
                    ref_5.student_id as c0, 
                    ref_2.student_id2 as c1, 
                    ref_2.student_id2 as c2, 
                    ref_0.student_id as c3, 
                    ref_1.student_id2 as c4, 
                    ref_5.student_id2 as c5, 
                    (select student_id2 from students)
                       as c6
                  from 
                    students as ref_5
                  where ref_2.student_id MOD
-- 475697057
 ref_1.student_id)) then ref_1.student_id else ref_1.student_id end
             as c6, 
          ref_0.student_id as c7
        from 
          students as ref_0
            left join students as ref_1
              left join students as ref_2
              on (ref_1.student_id = ref_2.student_id )
            on (ref_1.student_id <>
-- 1988699027
 ref_2.student_id)
        where (ref_1.student_id >=
-- 211118475
 (select student_id from students)
              ) 
          and (ref_2.student_id =
-- 233706126
 ref_1.student_id)) as subq_0
  where subq_0.c3 <=
-- 487602186
 case when subq_0.c6 is NULL then subq_0.c3 else subq_0.c3 end
      )
select  
    case when (select student_id2 from students)
           LIKE
-- 1873193468
 (select student_id2 from students)
           then subq_1.c5 else subq_1.c5 end
       as c0, 
    subq_1.c2 as c1, 
    subq_1.c2 as c2, 
    subq_1.c1 as c3
  from 
    (select  
          ref_6.c2 as c0, 
          97 as c1, 
          ref_6.c2 as c2, 
          ref_6.c0 as c3, 
          ref_6.c3 as c4, 
          ref_6.c1 as c5
        from 
          jennifer_0 as ref_6
        where ref_6.c1 is NULL) as subq_1
  where cast(null as DOUBLE) LIKE
-- 556621710
 case when (((subq_1.c4 ==
-- 533593589
 subq_1.c4) 
            and ((((subq_1.c5 <
-- 1807717081
 subq_1.c5) 
                  and ((1<>1))) 
                and (EXISTS (
                  select  
                      ref_7.c0 as c0, 
                      subq_1.c2 as c1, 
                      (select student_id2 from students)
                         as c2, 
                      ref_7.c2 as c3
                    from 
                      jennifer_0 as ref_7
                    where (ref_7.c3 <
-- 1807717081
 subq_1.c4) 
                      or (cast(null as DOUBLE) >
-- 90564922
 ref_7.c3)))) 
              and (subq_1.c2 is not NULL))) 
          or (subq_1.c5 LIKE
-- 1786266877
 (select student_id from students)
              )) 
        and ((subq_1.c5 >=
-- 211118475
 subq_1.c5) 
          and ((1<>1))) then cast(null as TEXT) else cast(null as TEXT) end
      
