WITH 
jennifer_0 AS (select  
    (select student_id from students)
       as c0, 
    ref_0.ttt as c1
  from 
    students3 as ref_0
            left join students as ref_1
            on (ref_1.student_id2 is not NULL)
          inner join students3 as ref_2
              right join students3 as ref_3
                inner join students as ref_4
                on (ref_3.ttt ||
-- 2143124030
 ref_3.xxxxxxxx)
              on (ref_4.student_id3 is not NULL)
            right join students as ref_5
            on ((ref_3.student_id4 &
-- 1918502651
 ref_5.student_id) 
                and ((1<>1)))
          on ((ref_2.student_id4 ^
-- 1280631491
 ref_0.student_id4) 
              and (ref_3.student_id4 is NULL))
        left join (select  
              ref_6.xxxxxxxx as c0, 
              (select student_id2 from students)
                 as c1, 
              ref_6.ttt as c2, 
              ref_6.student_id4 as c3, 
              ref_6.xxxxxxxx as c4, 
              ref_6.ttt as c5, 
              ref_6.student_id4 as c6
            from 
              students3 as ref_6
            where (1<>1)) as subq_0
        on ((select ttt from students3)
               &
-- 84353895
 ref_0.ttt)
      inner join (select  
            (select ttt from students3)
               as c0, 
            ref_9.student_id4 as c1, 
            ref_9.ttt as c2, 
            ref_9.xxxxxxxx as c3
          from 
            students as ref_7
                inner join students as ref_8
                on (ref_7.student_id3 = ref_8.student_id )
              inner join students3 as ref_9
              on (ref_9.xxxxxxxx AND
-- 1583571043
 ref_8.student_id3)
          where ref_7.student_id2 =
-- 324763920
 ref_9.xxxxxxxx) as subq_1
      on (subq_0.c0 %
-- 135497281
 (select ttt from students3)
            )
  where (VALUES
-- 1778818446
(
        subq_0.c4) |
-- 488663950
 ref_2.xxxxxxxx) 
    and (case when subq_1.c3 is NULL then subq_0.c6 else subq_0.c6 end
         XOR
-- 1826620483
 ref_2.ttt))
select  
    subq_2.c2 as c0, 
    subq_2.c1 as c1
  from 
    (select  
          ref_10.student_id2 as c0, 
          ref_14.student_id as c1, 
          ref_13.xxxxxxxx as c2
        from 
          students as ref_10
              inner join students as ref_11
                inner join students3 as ref_12
                on (ref_11.student_id2 is NULL)
              on (ref_10.student_id2 is NULL)
            inner join students3 as ref_13
              inner join students as ref_14
              on ((1<>1))
            on ((1=1))
        where (((((((1=1)) 
                    and (ref_12.xxxxxxxx |
-- 1066077375
 null)) 
                  or (ref_13.ttt <>
-- 824272813
 ref_13.xxxxxxxx)) 
                or (ref_12.xxxxxxxx =
-- 1414647625
 null)) 
              and (ref_11.student_id2 =
-- 846811127
 ref_10.student_id3)) 
            or (ref_13.student_id4 AND
-- 861543921
 ref_10.student_id2)) 
          or (((ref_13.ttt >
-- 1896306640
 ref_13.ttt) 
              and (ref_13.ttt <
-- 706043324
 ref_12.student_id4)) 
            and (ref_10.student_id XOR
-- 1647149314
 ref_11.student_id3))) as subq_2
  where case when (EXISTS (
          select  
              subq_2.c1 as c0, 
              subq_2.c1 as c1, 
              (select student_id2 from students)
                 as c2, 
              57 as c3, 
              subq_2.c0 as c4, 
              ref_15.student_id as c5, 
              ref_16.student_id as c6, 
              ref_16.student_id as c7, 
              ref_15.student_id2 as c8, 
              ref_16.student_id2 as c9, 
              ref_15.student_id3 as c10, 
              ref_15.student_id2 as c11, 
              subq_2.c0 as c12
            from 
              students as ref_15
                inner join students as ref_16
                on ((null <
-- 492067917
 (select ttt from students3)
                        ) 
                    and (null MOD
-- 1941690360
 subq_2.c1))
            where (select ttt from students3)
                 MOD
-- 1941690360
 11)) 
        or ((subq_2.c0 &
-- 1918502651
 subq_2.c1) 
          and ((subq_2.c2 >
-- 1548348142
 (select ttt from students3)
                ) 
            and (EXISTS (
              select  
                  ref_17.c1 as c0, 
                  ref_17.c1 as c1, 
                  subq_2.c2 as c2
                from 
                  jennifer_0 as ref_17
                where ((null >=
-- 950390868
 subq_2.c2) 
                    or ((1=1))) 
                  or (subq_2.c2 LIKE
-- 655495367
 ref_17.c1))))) then subq_2.c1 else subq_2.c1 end
       LIKE
-- 1503885238
 case when subq_2.c2 &
-- 463480570
 subq_2.c2 then subq_2.c2 else subq_2.c2 end
      
