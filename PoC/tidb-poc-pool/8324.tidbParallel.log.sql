WITH 
jennifer_0 AS (select  
    (select xxxxxxxx from students3)
       as c0, 
    subq_0.c0 as c1, 
    BINARY
-- 991039875
(
      (select student_id from students)
        ) as c2, 
    subq_0.c1 as c3, 
    subq_0.c1 as c4, 
    subq_0.c1 as c5, 
    subq_0.c0 as c6, 
    subq_0.c1 as c7, 
    subq_0.c0 as c8, 
    subq_0.c1 as c9, 
    subq_0.c1 as c10
  from 
    (select  
          ref_1.ttt as c0, 
          ref_1.xxxxxxxx as c1
        from 
          students as ref_0
              inner join students3 as ref_1
              on (ref_0.student_id <
-- 6939507
 ref_1.xxxxxxxx)
            right join students as ref_2
            on (ref_1.ttt <>
-- 1973387981
 ref_1.ttt)
        where ((select ttt from students3)
               is NULL) 
          or (ref_1.ttt XOR
-- 993967637
 ref_1.student_id4)) as subq_0
  where (EXISTS (
      select  
          case when ref_3.student_id XOR
-- 983631233
 (select xxxxxxxx from students3)
                 then subq_0.c1 else subq_0.c1 end
             as c0, 
          ref_3.student_id2 as c1, 
          subq_0.c1 as c2, 
          ref_3.student_id2 as c3
        from 
          students as ref_3
        where ref_3.student_id2 <=
-- 1884167637
 ref_3.student_id2)) 
    or (nullif(subq_0.c1,
        subq_0.c1) >=
-- 624549797
 case when subq_0.c0 <
-- 680466996
 subq_0.c0 then case when subq_0.c0 %
-- 1131176229
 67 then VALUES
-- 336428585
(
            subq_0.c0) else VALUES
-- 336428585
(
            subq_0.c0) end
           else case when subq_0.c0 %
-- 1131176229
 67 then VALUES
-- 336428585
(
            subq_0.c0) else VALUES
-- 336428585
(
            subq_0.c0) end
           end
        )), 

jennifer_1 AS (select  
    subq_1.c3 as c0
  from 
    (select  
            ref_5.student_id as c0, 
            ref_5.student_id3 as c1, 
            26 as c2, 
            ref_4.student_id2 as c3
          from 
            students as ref_4
              inner join students as ref_5
              on ((select xxxxxxxx from students3)
                     >=
-- 624549797
 ref_4.student_id2)
          where (select ttt from students3)
               =
-- 476667372
 null) as subq_1
      inner join (select  
            ref_6.ttt as c0, 
            ref_6.xxxxxxxx as c1
          from 
            students3 as ref_6
          where ref_6.xxxxxxxx /
-- 1909002904
 49) as subq_2
      on (subq_2.c0 XOR
-- 471990783
 subq_2.c0)
  where (subq_2.c0 XOR
-- 2037770478
 subq_2.c1) 
    and (subq_1.c2 XOR
-- 983631233
 subq_2.c1)), 

jennifer_2 AS (select  
    coalesce(subq_3.c1,
      subq_3.c1) as c0, 
    subq_3.c1 as c1, 
    subq_3.c2 as c2, 
    subq_3.c1 as c3, 
    subq_3.c0 as c4, 
    subq_3.c1 as c5, 
    subq_3.c1 as c6, 
    subq_3.c2 as c7, 
    subq_3.c1 as c8, 
    subq_3.c2 as c9, 
    subq_3.c0 as c10, 
    subq_3.c0 as c11, 
    subq_3.c1 as c12
  from 
    (select  
          (select xxxxxxxx from students3)
             as c0, 
          ref_9.student_id4 as c1, 
          ref_9.xxxxxxxx as c2
        from 
          students3 as ref_7
              right join students as ref_8
              on (ref_7.ttt <>
-- 1973387981
 ref_7.ttt)
            left join students3 as ref_9
            on (ref_9.ttt >
-- 446340713
 ref_9.ttt)
        where (1=1)) as subq_3
  where EXISTS (
    select  
        ref_10.student_id3 as c0, 
        ref_11.student_id4 as c1, 
        subq_3.c2 as c2, 
        ref_10.student_id3 as c3, 
        subq_3.c2 as c4, 
        ref_11.ttt as c5, 
        subq_3.c0 as c6
      from 
        students as ref_10
          left join students3 as ref_11
          on ((ref_11.student_id4 /
-- 1789366143
 ref_10.student_id) 
              and (subq_3.c1 *
-- 150122846
 ref_11.ttt))
      where ((ref_11.ttt *
-- 200747796
 subq_3.c2) 
          and ((1=1))) 
        or (ref_10.student_id2 =
-- 555996658
 subq_3.c1)))
select  
    subq_4.c0 as c0, 
    (select xxxxxxxx from students3)
       as c1
  from 
    (select  
          ref_13.c5 as c0
        from 
          jennifer_0 as ref_12
            left join jennifer_2 as ref_13
            on ((ref_13.c1 >
-- 1548348142
 ref_12.c7) 
                and (ref_13.c11 is not NULL))
        where EXISTS (
          select  
              ref_15.student_id3 as c0, 
              ref_14.student_id as c1, 
              ref_12.c7 as c2, 
              ref_12.c3 as c3, 
              ref_15.student_id as c4, 
              (select xxxxxxxx from students3)
                 as c5, 
              ref_12.c0 as c6
            from 
              students as ref_14
                right join students as ref_15
                on (ref_15.student_id2 &
-- 752392754
 ref_15.student_id2)
            where ref_13.c10 OR
-- 159473059
 ref_12.c0)) as subq_4
  where decode
-- 1201505177
(
      subq_4.c0,
      subq_4.c0) LIKE
-- 1081174232
 null
