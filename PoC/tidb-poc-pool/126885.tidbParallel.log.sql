WITH 
jennifer_0 AS (select  
    ref_5.ttt as c0, 
    ref_1.student_id as c1, 
    (select student_id4 from students3)
       as c2, 
    ref_2.student_id as c3, 
    ref_2.student_id as c4, 
    (select student_id3 from students)
       as c5, 
    ref_1.student_id as c6, 
    subq_0.c7 as c7, 
    case when (ref_3.student_id3 is NULL) 
        or ((select ttt from students3)
             <>
-- 1566589325
 subq_0.c0) then case when subq_0.c3 is not NULL then ref_6.student_id4 else ref_6.student_id4 end
         else case when subq_0.c3 is not NULL then ref_6.student_id4 else ref_6.student_id4 end
         end
       as c8, 
    subq_0.c6 as c9, 
    nullif(ref_6.xxxxxxxx,
      YEARWEEK
-- 1309681766
(
        ref_1.student_id3,
        null)) as c10, 
    ref_4.student_id2 as c11, 
    case when ref_2.student_id XOR
-- 1438730474
 ref_4.student_id2 then ref_4.student_id2 else ref_4.student_id2 end
       as c12, 
    ref_3.student_id as c13
  from 
    students as ref_0
                right join students as ref_1
                on (ref_0.student_id3 = ref_1.student_id )
              left join students as ref_2
              on ((select xxxxxxxx from students3)
                     <=
-- 1361589224
 (select xxxxxxxx from students3)
                    )
            right join students as ref_3
              left join students as ref_4
              on ((((null /
-- 501479573
 (select ttt from students3)
                          ) 
                      or (ref_4.student_id3 <
-- 1079945681
 (select xxxxxxxx from students3)
                          )) 
                    and (null =
-- 944614558
 (select xxxxxxxx from students3)
                        )) 
                  or (null >
-- 1258128816
 (select xxxxxxxx from students3)
                      ))
            on (((1<>1)) 
                and ((select ttt from students3)
                     <
-- 817255803
 ref_2.student_id3))
          right join students3 as ref_5
          on (ref_5.ttt <>
-- 1566589325
 ref_5.ttt)
        inner join students3 as ref_6
        on (ref_5.xxxxxxxx is not NULL)
      right join (select distinct 
            ref_8.ttt as c0, 
            ref_8.ttt as c1, 
            ref_8.ttt as c2, 
            ref_7.xxxxxxxx as c3, 
            ref_7.xxxxxxxx as c4, 
            ref_7.xxxxxxxx as c5, 
            ref_7.student_id4 as c6, 
            ref_7.student_id4 as c7, 
            ref_7.student_id4 as c8, 
            ref_7.student_id4 as c9, 
            ref_8.ttt as c10, 
            ref_7.student_id4 as c11
          from 
            students3 as ref_7
              inner join students3 as ref_8
              on (ref_7.student_id4 XOR
-- 494770793
 ref_7.xxxxxxxx)
          where EXISTS (
            select  
                ref_8.student_id4 as c0, 
                ref_9.student_id2 as c1
              from 
                students as ref_9
              where ref_7.ttt /
-- 501479573
 null)) as subq_0
      on (subq_0.c9 %
-- 1633066900
 subq_0.c4)
  where subq_0.c1 =
-- 1571049917
 (select ttt from students3)
      )
select  
    subq_1.c0 as c0, 
    subq_1.c1 as c1, 
    subq_1.c0 as c2, 
    subq_1.c0 as c3, 
    subq_1.c1 as c4
  from 
    (select  
          ref_11.ttt as c0, 
          78 as c1
        from 
          jennifer_0 as ref_10
            left join students3 as ref_11
            on (ref_10.c0 >=
-- 485885139
 ref_10.c10)
        where (select xxxxxxxx from students3)
             <=
-- 404319061
 case when ref_10.c4 is NULL then ref_11.student_id4 else ref_11.student_id4 end
            ) as subq_1
  where (null =
-- 1100976156
 coalesce(subq_1.c1,
        subq_1.c1)) 
    or (subq_1.c1 MOD
-- 1496280432
 VALUES
-- 1828468707
(
        subq_1.c0))
