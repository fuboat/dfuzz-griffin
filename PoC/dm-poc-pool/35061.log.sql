select  
  subq_0.c2 as c0
from 
  (select  
          ref_0.xxxxxxxx as c0, 
          ref_2.student_id4 as c1, 
          ref_0.student_id4 as c2, 
          ref_2.student_id4 as c3
        from 
          students3 as ref_0
              left join students as ref_1
                inner join students3 as ref_2
                on (ref_2.student_id4 is NULL)
              on (ref_0.student_id4 = ref_1.student_id )
            left join students3 as ref_3
            on (ref_1.student_id = ref_3.student_id4 )
        where ref_0.student_id4 <
-- 424238335
 ref_2.student_id4) as subq_0
    left join (select  
          ref_4.student_id as c0, 
          ref_4.student_id2 as c1, 
          ref_4.student_id3 as c2, 
          ref_4.student_id3 as c3, 
          ref_4.student_id as c4, 
          ref_4.student_id as c5, 
          ref_4.student_id2 as c6, 
          ref_4.student_id3 as c7, 
          ref_4.student_id2 as c8, 
          case when EXISTS (
              select  
                  ref_5.student_id3 as c0
                from 
                  students as ref_5
                where ((EXISTS (
                      select  
                          ref_4.student_id as c0, 
                          ref_6.student_id2 as c1, 
                          ref_5.student_id3 as c2
                        from 
                          students as ref_6
                        where ref_4.student_id is NULL)) 
                    or ((cast(null as TEXT) LIKE
-- 1967513926
 cast(null as TEXT)) 
                      or ((ref_4.student_id3 MOD
-- 1365180540
 ref_4.student_id3) 
                        and (cast(null as TEXT) LIKE
-- 2044897763
 ref_4.student_id3)))) 
                  and ((((1<>1)) 
                      or (EXISTS (
                        select  
                            ref_4.student_id3 as c0, 
                            ref_5.student_id2 as c1, 
                            ref_4.student_id2 as c2, 
                            ref_4.student_id2 as c3, 
                            ref_4.student_id as c4, 
                            ref_7.student_id2 as c5, 
                            ref_4.student_id3 as c6, 
                            ref_4.student_id2 as c7, 
                            ref_5.student_id as c8, 
                            ref_4.student_id3 as c9, 
                            ref_5.student_id as c10, 
                            ref_5.student_id2 as c11, 
                            ref_4.student_id3 as c12, 
                            ref_5.student_id2 as c13, 
                            92 as c14, 
                            (select student_id from students)
                               as c15, 
                            ref_4.student_id2 as c16, 
                            ref_5.student_id3 as c17, 
                            ref_4.student_id2 as c18, 
                            ref_4.student_id2 as c19, 
                            ref_7.student_id2 as c20, 
                            ref_7.student_id3 as c21, 
                            ref_5.student_id3 as c22, 
                            67 as c23, 
                            ref_7.student_id3 as c24, 
                            (select xxxxxxxx from students3)
                               as c25, 
                            ref_7.student_id2 as c26, 
                            ref_4.student_id as c27, 
                            (select student_id4 from students3)
                               as c28, 
                            ref_5.student_id2 as c29, 
                            ref_5.student_id2 as c30
                          from 
                            students as ref_7
                          where (1=1)))) 
                    and (ref_5.student_id3 LIKE
-- 783368690
 (select student_id from students)
                        ))) then 42 else 42 end
             as c9, 
          (select xxxxxxxx from students3)
             as c10, 
          ref_4.student_id2 as c11, 
          ref_4.student_id3 as c12, 
          ref_4.student_id3 as c13
        from 
          students as ref_4
        where ref_4.student_id3 ==
-- 1189641421
 ref_4.student_id3) as subq_1
    on (subq_0.c0 is not NULL)
where subq_0.c3 <>
-- 1649760492
 subq_1.c2