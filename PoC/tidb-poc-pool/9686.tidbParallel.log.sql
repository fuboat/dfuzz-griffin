WITH 
jennifer_0 AS (select  
    nullif(subq_0.c2,
      (select xxxxxxxx from students3)
        ) as c0, 
    subq_0.c1 as c1, 
    subq_0.c1 as c2, 
    subq_0.c0 as c3
  from 
    (select  
          (select student_id4 from students3)
             as c0, 
          ref_0.ttt as c1, 
          ref_0.xxxxxxxx as c2, 
          ref_0.ttt as c3
        from 
          students3 as ref_0
        where (ref_0.ttt AND
-- 536663264
 ref_0.xxxxxxxx) 
          and (EXISTS (
            select  
                ref_2.student_id as c0, 
                59 as c1, 
                ref_2.student_id2 as c2
              from 
                students as ref_1
                  right join students as ref_2
                  on (ref_0.ttt ^
-- 2041191228
 ref_0.ttt)
              where ((select student_id3 from students)
                     is not NULL) 
                and (ref_1.student_id3 |
-- 1667006157
 ref_0.ttt)))) as subq_0
  where subq_0.c0 %
-- 1597644449
 (select student_id from students)
      ), 

jennifer_1 AS (select  
    (select student_id2 from students)
       as c0
  from 
    (select  
          7 as c0, 
          ref_3.student_id4 as c1, 
          ref_3.xxxxxxxx as c2, 
          ref_4.student_id3 as c3, 
          ref_3.ttt as c4, 
          ref_4.student_id3 as c5, 
          ref_3.xxxxxxxx as c6, 
          ref_4.student_id2 as c7, 
          ref_4.student_id2 as c8, 
          ref_3.student_id4 as c9, 
          ref_3.ttt as c10, 
          ref_4.student_id3 as c11
        from 
          students3 as ref_3
            inner join students as ref_4
            on (ref_3.student_id4 = ref_4.student_id )
        where ref_3.student_id4 <>
-- 655441642
 nullif(null,
            ref_3.xxxxxxxx)) as subq_1
  where (subq_1.c6 LIKE
-- 1880795718
 subq_1.c4) 
    or (subq_1.c3 *
-- 14063062
 subq_1.c6)), 

jennifer_2 AS (select  
    subq_2.c5 as c0, 
    subq_2.c1 as c1
  from 
    (select  
          ref_6.student_id as c0, 
          ref_5.student_id3 as c1, 
          ref_8.xxxxxxxx as c2, 
          ref_5.student_id2 as c3, 
          ref_5.student_id as c4, 
          ref_8.ttt as c5, 
          (select student_id3 from students)
             as c6
        from 
          students as ref_5
            left join students as ref_6
                inner join students as ref_7
                  left join students3 as ref_8
                  on (ref_7.student_id3 = ref_8.student_id4 )
                on (((1<>1)) 
                    or (((ref_7.student_id is not NULL) 
                        and (ref_8.xxxxxxxx OR
-- 196233429
 ref_8.xxxxxxxx)) 
                      and ((ref_7.student_id3 /
-- 1837592201
 ref_8.xxxxxxxx) 
                        and (ref_8.ttt <=
-- 2119547937
 ref_7.student_id3))))
              inner join students as ref_9
              on (ref_8.ttt ||
-- 1542200638
 13)
            on ((ref_8.ttt =
-- 608794798
 ref_8.ttt) 
                or (ref_8.xxxxxxxx OR
-- 921677093
 ref_6.student_id2))
        where (1=1)) as subq_2
  where nullif(subq_2.c5,
      subq_2.c5) /
-- 1810892722
 subq_2.c5), 

jennifer_3 AS (select  
    subq_3.c5 as c0, 
    subq_3.c4 as c1, 
    subq_3.c2 as c2, 
    9 as c3, 
    subq_3.c0 as c4, 
    subq_3.c9 as c5, 
    subq_3.c0 as c6, 
    subq_3.c6 as c7, 
    subq_3.c2 as c8
  from 
    (select  
          ref_13.xxxxxxxx as c0, 
          (select student_id2 from students)
             as c1, 
          ref_10.student_id as c2, 
          (select student_id from students)
             as c3, 
          ref_13.ttt as c4, 
          ref_11.student_id as c5, 
          (select student_id from students)
             as c6, 
          (select student_id4 from students3)
             as c7, 
          ref_10.student_id3 as c8, 
          ref_10.student_id as c9, 
          ref_14.student_id4 as c10
        from 
          students as ref_10
            left join students as ref_11
              left join students as ref_12
                  inner join students3 as ref_13
                  on ((1<>1))
                inner join students3 as ref_14
                on (ref_13.student_id4 = ref_14.student_id4 )
              on (ref_11.student_id2 = ref_14.student_id4 )
            on (ref_13.student_id4 ||
-- 446739204
 ref_13.student_id4)
        where (1<>1)) as subq_3
  where nullif(subq_3.c2,
      subq_3.c5) is NULL), 

jennifer_4 AS (select  
    subq_5.c0 as c0
  from 
    (select  
          subq_4.c0 as c0, 
          12 as c1, 
          subq_4.c2 as c2, 
          subq_4.c3 as c3, 
          subq_4.c2 as c4, 
          (select student_id2 from students)
             as c5
        from 
          (select  
                ref_15.student_id4 as c0, 
                ref_15.xxxxxxxx as c1, 
                ref_15.ttt as c2, 
                ref_15.student_id4 as c3
              from 
                students3 as ref_15
              where (1=1)) as subq_4
        where subq_4.c0 OR
-- 566211289
 subq_4.c2) as subq_5
  where (select ttt from students3)
       ^
-- 749156109
 (select xxxxxxxx from students3)
      ), 

jennifer_5 AS (select  
    ref_18.student_id as c0
  from 
    students as ref_16
      inner join (select  
              ref_17.ttt as c0, 
              ref_17.xxxxxxxx as c1, 
              ref_17.student_id4 as c2, 
              ref_17.xxxxxxxx as c3, 
              ref_17.xxxxxxxx as c4, 
              ref_17.student_id4 as c5, 
              ref_17.ttt as c6, 
              65 as c7, 
              ref_17.xxxxxxxx as c8, 
              ref_17.ttt as c9, 
              (select student_id3 from students)
                 as c10, 
              ref_17.student_id4 as c11, 
              ref_17.ttt as c12, 
              ref_17.student_id4 as c13, 
              ref_17.student_id4 as c14, 
              ref_17.ttt as c15, 
              ref_17.xxxxxxxx as c16, 
              ref_17.student_id4 as c17, 
              ref_17.student_id4 as c18, 
              ref_17.student_id4 as c19, 
              ref_17.ttt as c20, 
              ref_17.xxxxxxxx as c21, 
              ref_17.ttt as c22, 
              ref_17.xxxxxxxx as c23, 
              ref_17.xxxxxxxx as c24, 
              ref_17.ttt as c25, 
              ref_17.xxxxxxxx as c26, 
              ref_17.ttt as c27
            from 
              students3 as ref_17
            where ref_17.ttt &&
-- 1390993487
 ref_17.xxxxxxxx) as subq_6
        right join students as ref_18
        on (subq_6.c5 /
-- 1837592201
 subq_6.c8)
      on (ref_16.student_id3 = ref_18.student_id )
  where case when EXISTS (
        select  
            ref_20.student_id4 as c0, 
            ref_20.ttt as c1, 
            ref_20.xxxxxxxx as c2, 
            ref_18.student_id2 as c3, 
            ref_20.xxxxxxxx as c4
          from 
            students3 as ref_19
                inner join students3 as ref_20
                on (ref_19.xxxxxxxx = ref_20.xxxxxxxx )
              inner join students as ref_21
              on (ref_20.student_id4 = ref_21.student_id )
          where (subq_6.c2 /
-- 1910528474
 ref_18.student_id) 
            and ((1<>1))) then VALUES
-- 308132867
(
        subq_6.c12) else VALUES
-- 308132867
(
        subq_6.c12) end
       %
-- 1727679954
 subq_6.c3)
select  
    nullif(ref_30.ttt,
      ref_22.ttt) as c0, 
    ref_27.student_id as c1, 
    case when (EXISTS (
          select  
              ref_24.c0 as c0
            from 
              students as ref_36
            where (1<>1))) 
        and (((((1<>1)) 
              and (((ref_29.c3 AND
-- 999751470
 ref_25.c2) 
                  and (((ref_29.c2 is NULL) 
                      or ((select student_id from students)
                           is NULL)) 
                    and (19 /
-- 1910528474
 ref_26.c5))) 
                or (ref_30.student_id4 is NULL))) 
            and (ref_23.c4 !=
-- 716510225
 ref_32.ttt)) 
          or (ref_26.c1 <
-- 740382040
 null)) then ref_24.c0 else ref_24.c0 end
       as c2
  from 
    students3 as ref_22
          inner join jennifer_3 as ref_23
            left join jennifer_5 as ref_24
              inner join jennifer_0 as ref_25
              on (ref_25.c0 OR
-- 1590968698
 ref_25.c1)
            on (ref_25.c1 LIKE
-- 429993781
 ref_23.c6)
          on (ref_24.c0 MOD
-- 1722307327
 (select ttt from students3)
                )
        inner join jennifer_3 as ref_26
          inner join students as ref_27
            right join students3 as ref_28
            on (ref_27.student_id = ref_28.student_id4 )
          on ((1<>1))
        on (ref_25.c2 LIKE
-- 928130539
 ref_23.c1)
      inner join jennifer_3 as ref_29
          inner join students3 as ref_30
            right join students3 as ref_31
              inner join students3 as ref_32
              on (ref_31.ttt /
-- 1810892722
 ref_31.ttt)
            on (ref_30.student_id4 = ref_31.student_id4 )
          on (ref_29.c4 >=
-- 660056565
 ref_29.c1)
        inner join jennifer_5 as ref_33
          inner join students3 as ref_34
            left join students as ref_35
            on ((1<>1))
          on (ref_35.student_id <
-- 1099994413
 ref_34.ttt)
        on (ref_31.ttt AND
-- 94509689
 ref_29.c5)
      on (((1=1)) 
          or (ref_25.c3 >=
-- 98520602
 ref_25.c1))
  where ref_30.ttt AND
-- 1691576879
 ref_26.c1
