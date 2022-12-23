WITH 
jennifer_0 AS (select  
    subq_0.c10 as c0, 
    subq_0.c11 as c1, 
    subq_0.c0 as c2, 
    subq_0.c10 as c3, 
    subq_1.c1 as c4, 
    subq_1.c1 as c5, 
    subq_1.c0 as c6, 
    subq_1.c0 as c7, 
    VALUES
-- 1356023860
(
      subq_0.c11) as c8, 
    subq_1.c0 as c9, 
    subq_0.c1 as c10, 
    subq_0.c8 as c11, 
    case when subq_0.c11 >=
-- 1486600478
 subq_0.c2 then subq_0.c6 else subq_0.c6 end
       as c12, 
    coalesce(subq_0.c11,
      TAN
-- 198050523
(
        null)) as c13
  from 
    (select  
            ref_0.ttt as c0, 
            ref_0.ttt as c1, 
            ref_0.ttt as c2, 
            (select student_id4 from students3)
               as c3, 
            ref_0.xxxxxxxx as c4, 
            ref_0.ttt as c5, 
            ref_0.xxxxxxxx as c6, 
            ref_0.xxxxxxxx as c7, 
            ref_0.ttt as c8, 
            ref_0.ttt as c9, 
            ref_0.xxxxxxxx as c10, 
            ref_0.student_id4 as c11, 
            ref_0.student_id4 as c12
          from 
            students3 as ref_0
          where ref_0.xxxxxxxx XOR
-- 1354894022
 ref_0.xxxxxxxx) as subq_0
      right join (select  
            ref_1.xxxxxxxx as c0, 
            ref_1.student_id4 as c1
          from 
            students3 as ref_1
          where ref_1.ttt !=
-- 242699481
 ref_1.xxxxxxxx) as subq_1
      on (subq_0.c2 ^
-- 525865015
 subq_0.c11)
  where subq_0.c0 is NULL), 

jennifer_1 AS (select  
    subq_2.c0 as c0, 
    subq_2.c1 as c1, 
    subq_2.c2 as c2, 
    subq_2.c3 as c3, 
    subq_2.c2 as c4
  from 
    (select  
          (select ttt from students3)
             as c0, 
          ref_2.ttt as c1, 
          ref_2.xxxxxxxx as c2, 
          ref_2.xxxxxxxx as c3
        from 
          students3 as ref_2
        where ref_2.student_id4 >
-- 1257812463
 ref_2.xxxxxxxx) as subq_2
  where (subq_2.c3 MOD
-- 708693060
 (select student_id from students)
        ) 
    and (subq_2.c1 %
-- 1643128635
 (select student_id from students)
        )), 

jennifer_2 AS (select  
    ref_7.student_id4 as c0, 
    ref_4.student_id3 as c1
  from 
    students3 as ref_3
          left join students as ref_4
          on (ref_3.student_id4 is NULL)
        right join students3 as ref_5
        on ((ref_3.ttt is NULL) 
            or ((ref_5.ttt |
-- 1872492765
 ref_5.xxxxxxxx) 
              and (ref_3.ttt &
-- 1441875192
 ref_5.xxxxxxxx)))
      inner join students3 as ref_6
              inner join students3 as ref_7
              on ((((1=1)) 
                    and ((1<>1))) 
                  and (((1=1)) 
                    or (ref_6.ttt *
-- 518360864
 null)))
            inner join students as ref_8
            on (ref_7.student_id4 |
-- 473608741
 ref_6.xxxxxxxx)
          right join students as ref_9
            inner join students as ref_10
            on (null !=
-- 301856330
 null)
          on (ref_7.xxxxxxxx is not NULL)
        inner join students as ref_11
        on (ref_7.ttt is not NULL)
      on (ref_3.ttt = ref_7.ttt )
  where ref_6.xxxxxxxx ||
-- 431539402
 ref_5.student_id4), 

jennifer_3 AS (select  
    62 as c0, 
    ref_12.ttt as c1
  from 
    students3 as ref_12
  where ref_12.xxxxxxxx &
-- 648990191
 case when ref_12.ttt <
-- 1711001519
 ref_12.ttt then ref_12.ttt else ref_12.ttt end
      )
select  
    (select student_id from students)
       as c0
  from 
    (select  
          31 as c0, 
          (select student_id4 from students3)
             as c1, 
          ref_17.c1 as c2, 
          ref_15.student_id4 as c3, 
          ref_13.c0 as c4
        from 
          jennifer_1 as ref_13
              left join jennifer_0 as ref_14
                inner join students3 as ref_15
                on (ref_14.c10 is not NULL)
              on (ref_14.c4 OR
-- 906012187
 ref_13.c2)
            left join jennifer_2 as ref_16
              left join jennifer_3 as ref_17
              on (ref_16.c0 = ref_17.c0 )
            on (ref_14.c8 >
-- 1142197940
 ref_14.c10)
        where ref_14.c6 /
-- 2108983020
 (select ttt from students3)
            ) as subq_3
  where ((1=1)) 
    and (subq_3.c3 ^
-- 1533562513
 subq_3.c2)
