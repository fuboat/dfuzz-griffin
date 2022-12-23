WITH 
jennifer_0 AS (select  
    case when (select student_id from students)
           >=
-- 1350490027
 (select student_id from students)
           then subq_0.c0 else subq_0.c0 end
       as c0, 
    case when (subq_0.c0 ==
-- 1189641421
 subq_0.c1) 
        and (subq_0.c1 is not NULL) then subq_0.c1 else subq_0.c1 end
       as c1, 
    subq_0.c1 as c2, 
    96 as c3, 
    subq_0.c1 as c4
  from 
    (select  
          case when EXISTS (
              select  
                  ref_1.student_id as c0, 
                  ref_1.student_id3 as c1, 
                  ref_1.student_id2 as c2, 
                  ref_1.student_id as c3, 
                  ref_1.student_id3 as c4, 
                  ref_0.student_id2 as c5, 
                  ref_0.student_id2 as c6, 
                  ref_1.student_id2 as c7, 
                  ref_0.student_id2 as c8, 
                  ref_0.student_id2 as c9, 
                  ref_1.student_id2 as c10
                from 
                  students as ref_1
                where (((ref_0.student_id <>
-- 1649760492
 ref_1.student_id3) 
                      and ((select xxxxxxxx from students3)
                           LIKE
-- 2044897763
 ref_1.student_id)) 
                    or (ref_0.student_id LIKE
-- 783368690
 ref_0.student_id)) 
                  or ((ref_1.student_id2 LIKE
-- 783368690
 ref_1.student_id2) 
                    or (((1=1)) 
                      or (ref_0.student_id3 !=
-- 1804289383
 ref_0.student_id3)))) then ref_0.student_id2 else ref_0.student_id2 end
             as c0, 
          ref_0.student_id3 as c1
        from 
          students as ref_0
        where (ref_0.student_id2 <>
-- 1649760492
 ref_0.student_id3) 
          and (((ref_0.student_id2 >=
-- 1350490027
 ref_0.student_id3) 
              or ((select student_id from students)
                   MOD
-- 1365180540
 (select student_id from students)
                  )) 
            and (85 >
-- 1025202362
 ref_0.student_id2))) as subq_0
  where (((subq_0.c0 !=
-- 1804289383
 subq_0.c1) 
        and (subq_0.c0 is not NULL)) 
      or ((cast(null as TEXT) LIKE
-- 2044897763
 subq_0.c1) 
        and (subq_0.c1 ==
-- 1189641421
 subq_0.c0))) 
    or ((subq_0.c0 >
-- 1025202362
 subq_0.c0) 
      and (subq_0.c0 =
-- 596516649
 subq_0.c0)))
select  
    subq_1.c3 as c0, 
    subq_1.c0 as c1, 
    subq_1.c2 as c2, 
    (select xxxxxxxx from students3)
       as c3
  from 
    (select  
          ref_4.xxxxxxxx as c0, 
          ref_2.c4 as c1, 
          ref_4.xxxxxxxx as c2, 
          ref_3.xxxxxxxx as c3
        from 
          jennifer_0 as ref_2
            inner join students3 as ref_3
              inner join students3 as ref_4
              on (ref_4.xxxxxxxx LIKE
-- 2044897763
 99)
            on ((EXISTS (
                  select  
                      ref_2.c0 as c0, 
                      ref_5.c1 as c1, 
                      ref_3.xxxxxxxx as c2, 
                      ref_4.xxxxxxxx as c3, 
                      (select student_id from students)
                         as c4
                    from 
                      jennifer_0 as ref_5
                    where ((1=1)) 
                      or (EXISTS (
                        select  
                            ref_2.c0 as c0, 
                            ref_6.xxxxxxxx as c1, 
                            ref_6.xxxxxxxx as c2, 
                            ref_2.c0 as c3, 
                            ref_2.c0 as c4, 
                            ref_4.xxxxxxxx as c5, 
                            ref_3.xxxxxxxx as c6
                          from 
                            students3 as ref_6
                          where (1<>1))))) 
                and (ref_2.c4 <
-- 424238335
 ref_2.c1))
        where ref_2.c2 <
-- 424238335
 (select student_id from students)
            ) as subq_1
  where subq_1.c1 MOD
-- 1365180540
 subq_1.c1
